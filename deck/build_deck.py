#!/usr/bin/env python3
"""Build the Ship of Theseus keynote deck.

Regenerate after editing presentation/*.md:

    python3 deck/build_deck.py

Output: deck/Ship-of-Theseus.pptx (PowerPoint 2007+, imports into LibreOffice Impress).

Design rules baked in here:
  - Dark theme on the Braidpoint palette, matching the demos (orange on near-black).
  - No code on slides. Every code block in the outline becomes a CODE SIDEBAR marker
    slide, because code is shown live in the editor.
  - Every demo is a placeholder slide sized to take a fallback capture.
  - Speaker notes carry the outline's speaker notes, so the deck is self-contained
    in Impress presenter view.
"""

import copy
import os
import re

from PIL import Image
from pptx import Presentation
from pptx.dml.color import RGBColor
from pptx.enum.shapes import MSO_SHAPE
from pptx.enum.text import MSO_ANCHOR, PP_ALIGN
from pptx.oxml.ns import qn
from pptx.util import Emu, Inches, Pt

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
OUT = os.path.join(HERE, "Ship-of-Theseus.pptx")

SHIP_SRC = os.path.join(REPO, "visuals", "Ship-of-Theseus.png")
SHIP_LIGHT = os.path.join(REPO, "visuals", "Ship-of-Theseus-light.png")

# ---------------------------------------------------------------- palette ---
# The Braidpoint mark: five strands in a ring, on black. Those strand colours are
# the brand palette, so the deck is built from them rather than from site CSS.
#   #ec6911 orange   #ba530d ring   #be350e rust
#   #6b144c purple   #468f99 teal   #315182 blue
# Ground is true black: it matches the mark's own field and the demos, which are
# Braidpoint orange on black (slide-materials.md, cross-cutting).
BG = RGBColor(0x00, 0x00, 0x00)
PANEL = RGBColor(0x16, 0x18, 0x1C)
PANEL2 = RGBColor(0x0D, 0x0F, 0x12)
RULE = RGBColor(0x2E, 0x32, 0x38)
TEXT = RGBColor(0xF2, 0xF3, 0xF4)
BODY = RGBColor(0xD2, 0xD6, 0xDA)
DIM = RGBColor(0x85, 0x8C, 0x94)
ORANGE = RGBColor(0xEC, 0x69, 0x11)
ORANGE_D = RGBColor(0xBA, 0x53, 0x0D)
RUST = RGBColor(0xBE, 0x35, 0x0E)
PURPLE = RGBColor(0x6B, 0x14, 0x4C)
BLUE = RGBColor(0x31, 0x51, 0x82)
TEAL = RGBColor(0x46, 0x8F, 0x99)
# a tint of the brand teal, lifted for legibility as small text on black
TEAL_LT = RGBColor(0x7F, 0xC0, 0xC9)
STRANDS = [TEAL, BLUE, PURPLE, RUST, ORANGE]

LOGO = os.path.join(HERE, "assets", "braidpoint-mark.png")

FONT = "Arial"
MONO = "Courier New"

W, H = 13.333, 7.5
ML, MR = 0.72, 0.72
CW = W - ML - MR

TITLE_Y = 0.52
RULE_Y = 1.44
BODY_Y = 1.78
BODY_B = 6.62
FOOT_Y = 6.86

TOKEN = re.compile(r"(\*\*.+?\*\*|`[^`]+`|~~.+?~~|\*[^*\n]+?\*)")

# "F\*" is written the way the outline writes it, but a bare asterisk next to the
# bold marker confuses the tokenizer. Swap it for a private-use sentinel before
# tokenizing and put it back when the run text is set.
FSTAR_SRC = "F\\*"
FSTAR = ""


def _protect(text):
    return text.replace(FSTAR_SRC, FSTAR)


def _restore(text):
    return text.replace(FSTAR, "F*")


def rgb(shape, color):
    shape.fill.solid()
    shape.fill.fore_color.rgb = color


def set_bg(slide, color=BG):
    fill = slide.background.fill
    fill.solid()
    fill.fore_color.rgb = color


def strike(run):
    run.font._rPr.set("strike", "sngStrike")


def add_runs(para, text, size, color, bold=False, font=FONT, italic=False, bold_color=None,
             mono_color=None):
    """Render **bold**, *italic*, `mono` and ~~strike~~ inline markers into runs.

    bold_color / mono_color let a caller keep emphasis inside its own colour band,
    which is what the dimmed ship-label frames need.
    """
    bcol = bold_color or TEXT
    mcol = mono_color or TEAL_LT
    for part in TOKEN.split(_protect(text)):
        if not part:
            continue
        run = para.add_run()
        run.font.size = Pt(size)
        run.font.name = font
        run.font.italic = italic
        if part.startswith("**") and part.endswith("**"):
            run.text = _restore(part[2:-2])
            run.font.bold = True
            run.font.color.rgb = bcol
        elif part.startswith("`") and part.endswith("`"):
            run.text = _restore(part[1:-1])
            run.font.name = MONO
            run.font.size = Pt(size - 1)
            run.font.color.rgb = mcol
            run.font.bold = bold
        elif part.startswith("~~") and part.endswith("~~"):
            run.text = _restore(part[2:-2])
            run.font.color.rgb = DIM
            strike(run)
        elif part.startswith("*") and part.endswith("*") and len(part) > 2:
            run.text = _restore(part[1:-1])
            run.font.italic = True
            run.font.bold = bold
            run.font.color.rgb = color
        else:
            run.text = _restore(part)
            run.font.bold = bold
            run.font.color.rgb = color
    return para


def textbox(slide, x, y, w, h, align=PP_ALIGN.LEFT, anchor=MSO_ANCHOR.TOP, wrap=True):
    box = slide.shapes.add_textbox(Inches(x), Inches(y), Inches(w), Inches(h))
    tf = box.text_frame
    tf.word_wrap = wrap
    tf.margin_left = tf.margin_right = tf.margin_top = tf.margin_bottom = 0
    tf.vertical_anchor = anchor
    tf.paragraphs[0].alignment = align
    return box, tf


def line_para(tf, first=False):
    return tf.paragraphs[0] if first else tf.add_paragraph()


def hrule(slide, x, y, w, color=RULE, pt=1.25):
    ln = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(x), Inches(y), Inches(w), Pt(pt))
    rgb(ln, color)
    ln.line.fill.background()
    ln.shadow.inherit = False
    return ln


def chip(slide, x, y, text, fill=ORANGE, fg=RGBColor(0x14, 0x17, 0x1A), w=None, size=10.5):
    w = w or (0.13 * len(text) + 0.34)
    box = slide.shapes.add_shape(MSO_SHAPE.ROUNDED_RECTANGLE, Inches(x), Inches(y), Inches(w), Inches(0.28))
    rgb(box, fill)
    box.line.fill.background()
    box.shadow.inherit = False
    try:
        box.adjustments[0] = 0.28
    except Exception:
        pass
    tf = box.text_frame
    tf.margin_left = tf.margin_right = tf.margin_top = tf.margin_bottom = 0
    tf.word_wrap = False
    p = tf.paragraphs[0]
    p.alignment = PP_ALIGN.CENTER
    r = p.add_run()
    r.text = text
    r.font.size = Pt(size)
    r.font.bold = True
    r.font.name = FONT
    r.font.color.rgb = fg
    return box


def notes(slide, text):
    if not text:
        return
    slide.notes_slide.notes_text_frame.text = text.strip().replace(FSTAR_SRC, "F*")


# ------------------------------------------------------------- slide kinds ---


class Deck:
    def __init__(self):
        self.prs = Presentation()
        self.prs.slide_width = Inches(W)
        self.prs.slide_height = Inches(H)
        self.blank = self.prs.slide_layouts[6]
        self.section = ""
        self.timing = ""
        self.n = 0

    def new(self, footer=True):
        slide = self.prs.slides.add_slide(self.blank)
        set_bg(slide)
        self.n += 1
        if footer:
            _, tf = textbox(slide, ML, FOOT_Y, CW * 0.7, 0.3)
            p = tf.paragraphs[0]
            r = p.add_run()
            r.text = f"{self.section}   ·   {self.timing}" if self.timing else self.section
            r.font.size = Pt(9.5)
            r.font.name = FONT
            r.font.color.rgb = DIM
            _, tf2 = textbox(slide, W - MR - 1.2, FOOT_Y, 1.2, 0.3, align=PP_ALIGN.RIGHT)
            p2 = tf2.paragraphs[0]
            r2 = p2.add_run()
            r2.text = str(self.n)
            r2.font.size = Pt(9.5)
            r2.font.name = FONT
            r2.font.color.rgb = DIM
        return slide

    def head(self, slide, title, kicker=None, cut=None):
        y = TITLE_Y
        if kicker:
            _, tf = textbox(slide, ML, y - 0.30, CW, 0.3)
            r = tf.paragraphs[0].add_run()
            r.text = kicker.upper()
            r.font.size = Pt(11)
            r.font.bold = True
            r.font.name = FONT
            r.font.color.rgb = TEAL_LT
            y += 0.06
        _, tf = textbox(slide, ML, y, CW - 1.6, 0.95)
        p = tf.paragraphs[0]
        add_runs(p, title, 31, ORANGE, bold=True)
        hrule(slide, ML, RULE_Y, CW)
        if cut:
            chip(slide, W - MR - 1.55, TITLE_Y + 0.06, cut, fill=PANEL, fg=DIM, w=1.55)

    # -- kinds ------------------------------------------------------------
    def strand_bar(self, slide, x, y, w, h=0.075):
        """The five strands of the mark, laid flat. Brand motif, used sparingly."""
        seg = w / len(STRANDS)
        for i, col in enumerate(STRANDS):
            s = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(x + i * seg), Inches(y), Inches(seg), Inches(h))
            rgb(s, col)
            s.line.fill.background()
            s.shadow.inherit = False

    def logo(self, slide, x, y, size):
        if os.path.exists(LOGO):
            slide.shapes.add_picture(LOGO, Inches(x), Inches(y), Inches(size), Inches(size))

    def title_slide(self, title, sub, byline, note=""):
        slide = self.new(footer=False)
        band = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0), Inches(0), Inches(0.34), Inches(H))
        rgb(band, ORANGE)
        band.line.fill.background()
        band.shadow.inherit = False
        self.logo(slide, W - 3.75, 2.34, 2.9)
        _, tf = textbox(slide, 1.5, 1.95, W - 5.6, 1.9)
        p = tf.paragraphs[0]
        p.line_spacing = 1.06
        r = p.add_run()
        r.text = title
        r.font.size = Pt(42)
        r.font.bold = True
        r.font.name = FONT
        r.font.color.rgb = TEXT
        _, tf = textbox(slide, 1.5, 3.94, W - 5.6, 0.7)
        r = tf.paragraphs[0].add_run()
        r.text = sub
        r.font.size = Pt(27)
        r.font.name = FONT
        r.font.color.rgb = ORANGE
        hrule(slide, 1.5, 4.86, 3.2, ORANGE_D, pt=2)
        _, tf = textbox(slide, 1.5, 5.05, W - 3.0, 0.6)
        r = tf.paragraphs[0].add_run()
        r.text = byline
        r.font.size = Pt(15)
        r.font.name = FONT
        r.font.color.rgb = DIM
        notes(slide, note)
        return slide

    def divider(self, act, question, timing, note=""):
        slide = self.new(footer=False)
        panel = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0), Inches(2.35), Inches(W), Inches(2.5))
        rgb(panel, PANEL2)
        panel.line.fill.background()
        panel.shadow.inherit = False
        bar = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0), Inches(2.35), Inches(0.22), Inches(2.5))
        rgb(bar, ORANGE)
        bar.line.fill.background()
        bar.shadow.inherit = False
        self.strand_bar(slide, 1.15, 4.66, 3.6)
        _, tf = textbox(slide, 1.15, 2.72, W - 2.3, 0.8)
        r = tf.paragraphs[0].add_run()
        r.text = act
        r.font.size = Pt(38)
        r.font.bold = True
        r.font.name = FONT
        r.font.color.rgb = ORANGE
        _, tf = textbox(slide, 1.15, 3.66, W - 2.3, 0.7)
        p = tf.paragraphs[0]
        add_runs(p, question, 21, BODY, italic=True)
        _, tf = textbox(slide, 1.15, 4.28, W - 2.3, 0.4)
        r = tf.paragraphs[0].add_run()
        r.text = timing
        r.font.size = Pt(13)
        r.font.name = FONT
        r.font.color.rgb = TEAL_LT
        notes(slide, note)
        return slide

    def bullets(self, title, items, kicker=None, lead=None, foot=None, note="", cut=None, size=17):
        slide = self.new()
        self.head(slide, title, kicker, cut)
        y = BODY_Y
        if lead:
            _, tf = textbox(slide, ML, y, CW, 0.8)
            p = tf.paragraphs[0]
            add_runs(p, lead, size + 2, BODY)
            y += 0.42 + 0.30 * (len(lead) // 110)
        avail = BODY_B - y - (0.75 if foot else 0.12)
        box, tf = textbox(slide, ML, y, CW, avail)
        first = True
        for it in items:
            level, text = (it if isinstance(it, tuple) else (0, it))
            p = line_para(tf, first)
            first = False
            p.space_after = Pt(11 if level == 0 else 6)
            p.space_before = Pt(0)
            if level == 0:
                run = p.add_run()
                run.text = "▪  "
                run.font.size = Pt(size)
                run.font.name = FONT
                run.font.color.rgb = ORANGE
                add_runs(p, text, size, BODY)
            elif level == 1:
                p.level = 1
                run = p.add_run()
                run.text = "        –  "
                run.font.size = Pt(size - 2)
                run.font.name = FONT
                run.font.color.rgb = TEAL
                add_runs(p, text, size - 2, DIM)
            else:  # level 2 == plain paragraph, no bullet
                add_runs(p, text, size, BODY)
        if foot:
            fbox = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(ML), Inches(BODY_B - 0.62), Inches(CW), Inches(0.62))
            rgb(fbox, PANEL)
            fbox.line.fill.background()
            fbox.shadow.inherit = False
            tf = fbox.text_frame
            tf.margin_left = Inches(0.22)
            tf.margin_right = Inches(0.22)
            tf.margin_top = tf.margin_bottom = 0
            tf.vertical_anchor = MSO_ANCHOR.MIDDLE
            tf.word_wrap = True
            add_runs(tf.paragraphs[0], foot, 15, ORANGE)
        notes(slide, note)
        return slide

    def statement(self, title, quote, items=None, kicker=None, note="", cut=None):
        slide = self.new()
        self.head(slide, title, kicker, cut)
        qbox = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(ML), Inches(BODY_Y + 0.15), Inches(CW), Inches(1.85))
        rgb(qbox, PANEL2)
        qbox.line.fill.background()
        qbox.shadow.inherit = False
        bar = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(ML), Inches(BODY_Y + 0.15), Inches(0.09), Inches(1.85))
        rgb(bar, ORANGE)
        bar.line.fill.background()
        bar.shadow.inherit = False
        tf = qbox.text_frame
        tf.margin_left = Inches(0.5)
        tf.margin_right = Inches(0.42)
        tf.margin_top = tf.margin_bottom = 0
        tf.word_wrap = True
        tf.vertical_anchor = MSO_ANCHOR.MIDDLE
        add_runs(tf.paragraphs[0], quote, 23, TEXT)
        if items:
            _, tf = textbox(slide, ML, BODY_Y + 2.32, CW, BODY_B - BODY_Y - 2.4)
            first = True
            for it in items:
                p = line_para(tf, first)
                first = False
                p.space_after = Pt(11)
                run = p.add_run()
                run.text = "▪  "
                run.font.size = Pt(16.5)
                run.font.name = FONT
                run.font.color.rgb = ORANGE
                add_runs(p, it, 16.5, BODY)
        notes(slide, note)
        return slide

    def table(self, title, headers, rows, widths=None, kicker=None, lead=None, foot=None,
              note="", cut=None, size=14):
        slide = self.new()
        self.head(slide, title, kicker, cut)
        y = BODY_Y
        if lead:
            _, tf = textbox(slide, ML, y, CW, 0.6)
            add_runs(tf.paragraphs[0], lead, 16, BODY)
            y += 0.52
        ncol = len(headers) if headers else len(rows[0])
        widths = widths or [1.0 / ncol] * ncol
        nrow = len(rows) + (1 if headers else 0)
        avail = (BODY_B - y) - (0.78 if foot else 0.05)
        rowh = min(0.60, max(0.34, avail / nrow))
        y += max(0.0, (avail - rowh * nrow) / 2.0)
        gfx = slide.shapes.add_table(nrow, ncol, Inches(ML), Inches(y), Inches(CW), Inches(rowh * nrow))
        tbl = gfx.table
        tbl.first_row = bool(headers)
        tbl.horz_banding = False
        # kill the inherited light table style
        tblPr = tbl._tbl.find(qn("a:tblPr"))
        for child in list(tblPr):
            if child.tag == qn("a:tableStyleId"):
                tblPr.remove(child)
        for i, frac in enumerate(widths):
            tbl.columns[i].width = Emu(int(Inches(CW) * frac))
        data = ([headers] if headers else []) + rows
        for r, row in enumerate(data):
            tbl.rows[r].height = Inches(rowh)
            for c, cell_text in enumerate(row):
                cell = tbl.cell(r, c)
                cell.margin_left = Inches(0.16)
                cell.margin_right = Inches(0.12)
                cell.margin_top = Inches(0.05)
                cell.margin_bottom = Inches(0.05)
                cell.vertical_anchor = MSO_ANCHOR.MIDDLE
                if headers and r == 0:
                    rgb(cell, ORANGE_D)
                    col, bold = TEXT, True
                else:
                    rgb(cell, PANEL if (r % 2 == (1 if headers else 0)) else PANEL2)
                    col, bold = BODY, False
                p = cell.text_frame.paragraphs[0]
                cell.text_frame.word_wrap = True
                add_runs(p, str(cell_text), size, col, bold=bold)
        if foot:
            fbox = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(ML), Inches(BODY_B - 0.62), Inches(CW), Inches(0.62))
            rgb(fbox, PANEL)
            fbox.line.fill.background()
            fbox.shadow.inherit = False
            tf = fbox.text_frame
            tf.margin_left = Inches(0.22)
            tf.margin_right = Inches(0.22)
            tf.margin_top = tf.margin_bottom = 0
            tf.vertical_anchor = MSO_ANCHOR.MIDDLE
            tf.word_wrap = True
            add_runs(tf.paragraphs[0], foot, 15, ORANGE)
        notes(slide, note)
        return slide

    def holder(self, label, title, meta, hint, note="", label_fill=ORANGE, cut=None):
        """A placeholder slide: live demo, code sidebar, or graphic to drop in."""
        slide = self.new()
        chip(slide, ML, TITLE_Y - 0.04, label, fill=label_fill)
        _, tf = textbox(slide, ML, TITLE_Y + 0.36, CW - 1.6, 0.8)
        add_runs(tf.paragraphs[0], title, 28, ORANGE, bold=True)
        _, tf = textbox(slide, ML, TITLE_Y + 1.08, CW, 0.34)
        r = tf.paragraphs[0].add_run()
        r.text = meta
        r.font.size = Pt(13)
        r.font.name = FONT
        r.font.color.rgb = TEAL_LT
        if cut:
            chip(slide, W - MR - 1.55, TITLE_Y + 0.06, cut, fill=PANEL, fg=DIM, w=1.55)
        frame = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(ML), Inches(2.16), Inches(CW), Inches(4.34))
        frame.fill.background()
        frame.shadow.inherit = False
        frame.line.color.rgb = ORANGE_D
        frame.line.width = Pt(1.5)
        try:
            from pptx.enum.dml import MSO_LINE_DASH_STYLE

            frame.line.dash_style = MSO_LINE_DASH_STYLE.DASH
        except Exception:
            pass
        tf = frame.text_frame
        tf.word_wrap = True
        tf.vertical_anchor = MSO_ANCHOR.MIDDLE
        tf.margin_left = tf.margin_right = Inches(0.6)
        for i, block in enumerate(hint.split("\n\n")):
            p = tf.paragraphs[0] if i == 0 else tf.add_paragraph()
            p.alignment = PP_ALIGN.CENTER
            p.space_after = Pt(10)
            add_runs(p, block, 15, DIM, italic=True)
        notes(slide, note)
        return slide

    def ship(self, caption, labels, changed=(), dim_all_except=None, note="", sub=None):
        """One frame of the eight-frame ship sequence: image fixed, only text moves."""
        slide = self.new()
        pic_w = 6.6
        pic_h = pic_w * 768 / 1359
        pic_x = (W - pic_w) / 2
        pic_y = 1.92
        if os.path.exists(SHIP_LIGHT):
            slide.shapes.add_picture(SHIP_LIGHT, Inches(pic_x), Inches(pic_y), Inches(pic_w), Inches(pic_h))
        waterline_y = pic_y + pic_h * 0.575
        wl = hrule(slide, 0.45, waterline_y, W - 0.9, RULE, pt=1)
        _, tf = textbox(slide, 0.45, waterline_y - 0.30, 1.6, 0.25)
        r = tf.paragraphs[0].add_run()
        r.text = "WATERLINE"
        r.font.size = Pt(9)
        r.font.bold = True
        r.font.name = FONT
        r.font.color.rgb = RULE

        _, tf = textbox(slide, ML, TITLE_Y + 0.10, CW, 0.7)
        add_runs(tf.paragraphs[0], caption, 26, ORANGE, bold=True)
        if sub:
            _, tf = textbox(slide, ML, TITLE_Y + 0.78, CW, 0.4)
            add_runs(tf.paragraphs[0], sub, 14, DIM, italic=True)

        # anchors: (x, y, width, align) keyed by the label numbers in label-sequence.md
        anchors = {
            1: (0.50, 2.02, 2.55, PP_ALIGN.LEFT),
            2: (0.50, 2.92, 2.55, PP_ALIGN.LEFT),
            4: (0.50, 4.42, 2.55, PP_ALIGN.LEFT),
            7: (W - 0.50 - 2.75, 2.02, 2.75, PP_ALIGN.RIGHT),
            3: (W - 0.50 - 2.75, 2.92, 2.75, PP_ALIGN.RIGHT),
            6: (W - 0.50 - 2.75, 4.42, 2.75, PP_ALIGN.RIGHT),
            8: (W - 0.50 - 2.75, 5.22, 2.75, PP_ALIGN.RIGHT),
            5: ((W - 4.6) / 2, 6.02, 4.6, PP_ALIGN.CENTER),
        }
        for num, text in labels.items():
            if not text:
                continue
            x, y, w, align = anchors[num]
            _, tf = textbox(slide, x, y, w, 0.75, align=align)
            p = tf.paragraphs[0]
            if dim_all_except is not None and num != dim_all_except:
                add_runs(p, text, 12.5, RULE, bold_color=RULE, mono_color=RULE)
            elif dim_all_except is not None:
                add_runs(p, text, 17, ORANGE, bold_color=ORANGE, mono_color=ORANGE)
            elif num in changed:
                add_runs(p, text, 14, ORANGE, bold_color=ORANGE, mono_color=ORANGE)
            else:
                add_runs(p, text, 12.5, DIM, bold_color=DIM, mono_color=DIM)
        notes(slide, note)
        return slide

    def save(self):
        self.prs.save(OUT)


# --------------------------------------------------------------- ship asset --


def make_light_ship():
    """The visuals README asks for light-on-transparent so the hull sits on the dark
    deck without a plate. The committed asset is dark-on-white, so invert it."""
    if not os.path.exists(SHIP_SRC):
        return
    im = Image.open(SHIP_SRC).convert("RGBA")
    px = im.load()
    w, h = im.size
    for y in range(h):
        for x in range(w):
            r, g, b, a = px[x, y]
            lum = (r + g + b) / 3
            # white paper -> transparent, ink -> light warm grey
            alpha = int(max(0, min(255, 255 - lum)))
            px[x, y] = (0xC9, 0xCD, 0xD1, alpha)
    im.save(SHIP_LIGHT)


# -------------------------------------------------------------------- build --


def build():
    make_light_ship()
    d = Deck()

    # ============================================================ COLD OPEN ==
    d.section = "COLD OPEN"
    d.timing = "0:00–0:03"
    d.holder(
        "LIVE  ·  COLD OPEN",
        "The board is already breathing",
        "Switch 1 of 4   ·   capture feed / doc-cam   ·   20 seconds of talk over it",
        "Nothing on the projector but the board.\n\nDrop fallback asset #2 (30 s loop of the board breathing) here if the feed fails.",
        note=(
            "The Arty A7-100T is already breathing. Four green LEDs in a sinusoidal chasing wave, RGB following.\n\n"
            "Do not explain it yet. Let it run while you say your name. One line only: \"That board is running a "
            "functional program. No Verilog, no VHDL, no hardware-specific syntax in the source. I'll come back to "
            "it at the end.\" Then switch to slides. Total: twenty seconds. Resist elaborating: the value is the "
            "unanswered question you leave hanging for the next forty minutes.\n\n"
            "The cold open exists for two reasons. Out loud: it is a teaser. Quietly: it is the dry run. It proves "
            "the capture feed switches, the board is powered, the bitstream is loaded and the display chain works, "
            "at minute one, when there is still time to fall back. If it fails you have lost nothing and gained "
            "forty minutes of warning."
        ),
    )

    d.section = "TITLE"
    d.timing = "0:03–0:06"
    d.title_slide(
        "The Clef Programming Language",
        "A Ship of Theseus Story",
        "Houston Haynes   ·   Braidpoint   ·   Carolina Code Conference 2026",
        note=(
            "\"Last year I stood here and showed you Firefly, an F# compiler going native to CPU, GPU and beyond. "
            "This year almost none of that code still exists.\"\n\nPause.\n\n\"And it's the same project. That's the talk.\""
        ),
    )

    # =============================================================== ACT I ===
    d.section = "ACT I  ·  THE SHIP"
    d.timing = "0:06–0:16:30"
    d.divider(
        "Act I: The Ship",
        "What was the ship, and what was it for?",
        "0:06–0:16:30   ·   10.5 minutes   ·   WrenHello live at ~0:11",
    )

    d.statement(
        "The paradox",
        "A ship's planks are replaced until none of the original boards remain.\nIs it the same ship?",
        note=(
            "Plant it and promise not to settle it. That is the setup for the close, and it is deliberately against "
            "expectation.\n\n"
            "Per the capstone plan, the promise is now: \"You'd expect me to pick one of those. I'm not going to, and "
            "at the end, I'm not going to be the one who answers. Hold that.\"\n\n"
            "Do not explain further. The refusal has to arrive in the close, not here."
        ),
    )

    d.bullets(
        "Last year's ship",
        [
            "**F#** as the surface language",
            "**F\\*** for proof obligations, discharged by Z3",
            "**F# Compiler Services** as the front end to an MLIR translation layer",
            "**MLIR → LLVM** as the first lowering path",
            "A 5.5 KB native `hello world` against .NET AOT's 3.5 MB",
            "The promise of *and beyond*: GPU, and dataflow architectures past von Neumann",
        ],
        lead="What I showed in August 2025:",
        note=(
            "Move fast. The room that was here last year remembers. The room that wasn't only needs the shape. Do NOT "
            "re-run the hello-world size comparison: it was last year's punchline and repeating it spends three "
            "minutes buying nothing.\n\n"
            "Compress harder now that WrenHello lands two slides later: the 2025 stack is about to be on screen, "
            "alive, so this slide only needs the list. Thirty seconds of the savings fund the demo.\n\n"
            "Bookend plant (capstone): \"Two things from that talk to hold on to: a little demo that asked for your "
            "name, and proof obligations discharged by a solver. Both are coming back at the very end, and neither "
            "looks the way it did.\""
        ),
    )

    d.statement(
        "The true thesis, zoomed out",
        "A concurrency-focused programming language in the ML tradition able to describe work without describing "
        "where that work runs, with a compiler able to place it on multiple substrates, and prove the placement "
        "is safe.",
        [
            "That sentence contains no F#, no F\\*, no Firefly. **That is the form.** Everything else was a plank.",
        ],
        note=(
            "This is the hinge of the talk. Deliver it slowly. Everything in Act II is \"we replaced a plank\". "
            "Everything in Act III is \"the form held.\"\n\n"
            "NEVER CUT. The 09:00 room is thin at the start and full by 0:15, so this landing around 0:10 is "
            "deliberate."
        ),
    )

    d.bullets(
        "The long shared edge",
        [
            "It is no longer *F# that compiles elsewhere*. Clef has its own grammar, its own semantics, its own type universe.",
            "The shared edge is **conceptual lineage**: Hindley-Milner inference, algebraic data types, computation expressions, `MailboxProcessor`'s actor shape by way of Erlang.",
            "And this year it is also an **operational seam**: the next ninety seconds have Fable on one side of it and Clef on the other.",
            "OCaml is still upstream of all of it. So is Gabriel's LISP, further back.",
        ],
        lead="Last year's framing: a clear break from .NET with a *long shared edge* with the .NET and Fable "
        "ecosystems. A year on, that edge is **longer, and it is a different kind of edge**.",
        note=(
            "For the F# people in the room, this is the emotionally loaded slide. Be generous and be honest: \"I did "
            "not leave because F# was wrong. I left because I wanted something F# was never trying to be, and the "
            ".NET runtime is load-bearing for almost everything F# is good at.\" Do not disparage. Several people in "
            "that room have shipped more F# than you have.\n\n"
            "If asked for the type-system name: F# is Hindley-Milner (Damas-Milner) with let-polymorphism, directly "
            "descended from OCaml by way of Caml.NET, extended with .NET nominal types and Kennedy's dimensional "
            "unification, and deliberately stopping short of dependent types so inference stays automatic."
        ),
    )

    d.holder(
        "LIVE DEMO",
        "WrenHello: the seam made manifest",
        "",
        "One window: the counter, with the web inspector console docked beneath it.\n\n"
        "Drop fallback asset #5 (counter + console showing the round trip) here.",
        note=(
            "STATE THE CLAIM BEFORE THE FIRST CLICK, same rule as Act III: \"One contract file, two compilers. The "
            "buttons are F#, compiled by Fable into SolidJS. The counter lives in a native binary compiled by "
            "Composer. src/Shared/Protocol.fs is compiled by BOTH, so the two worlds agree by construction.\"\n\n"
            "THE NINETY SECONDS:\n"
            "1. Click +5, +5, +1. The number moves, and the console shows every round trip: Adjust out, "
            "CounterChanged back. The sum is computed in the native binary, not in the page.\n"
            "2. The weld, and what the size means: \"There is no web server here and no files on disk. The UI is "
            "welded into the binary's .rodata, and the whole application is a 77-kilobyte executable on the system "
            "WebView. That is not compression: the binary carries the compute graph this program reaches. What you "
            "never call never ships.\"\n"
            "3. The plant, one sentence, then switch back: \"File that contract away: one file, owned by neither "
            "side, compiled by both. It comes back near the end with a hardware boundary in the middle.\"\n\n"
            "This is an exhibit you point at, not a demo you explore. Last year's overrun came from a web demo "
            "eating the middle of the talk: the cap is the discipline that makes it safe here.\n\n"
            "CLAIM DISCIPLINE: the splash chip names the bridge as DESIGNED (Signals to BAREWire to WebSocket). What "
            "runs today is the WebView script-message channel carrying the same shared types. Do not say BAREWire is "
            "running here. If it comes up: \"The chip states the target architecture. Today the transport is the "
            "WebView's script channel, and the swap to BAREWire frames touches neither the contract nor the UI.\"\n\n"
            "SCOPE GUARD: this demo claims the EDGE. HelloWayland claims NO HOST LANGUAGE. Do not let them blur.\n\n"
            "For the F# room this is the warmest evidence in the act: Fable is not a museum piece in this story, it "
            "is load-bearing, this year, in this app."
        ),
    )

    d.bullets(
        "What changed my mind about the surface",
        [
            "The work is **Andrew Kennedy's**: dimension folded into type inference itself, checked and inferred like any other type. F# ships it as units of measure.",
            "Years before that, Syme's call-out of **Wadler's \"Theorems for Free!\"** is what started this whole effort. A type, on its own, yields theorems about the code it governs: proofs nobody sat down to write.",
            (2, ""),
            (2, "**What the thread ran into:**"),
            "In F#, units are a **design-time constraint**: the effects are preserved, the structure is erased at the IL boundary, because the CLR has no representation for it. Zero cost, and a genuine strength.",
            "On a microcontroller through the .NET runtime, they become state machines inside allocated runtime units: real cost, at exactly the tier that cannot afford it.",
            "What I needed was for the **structure** to survive into the lowering, not just the effects.",
        ],
        lead="The thing that forced the language question was **units**, not aesthetics. And the units thread has a "
        "provenance: **dimensional types were Don Syme's suggestion.**",
        foot="That is a type-universe problem rather than a library problem.",
        size=15.5,
        note=(
            "The provenance is the strongest shared-edge evidence in the act: the person most identified with F# "
            "supplied both seeds, the proof idea and the type idea.\n\n"
            "\"Dimensional types were Don Syme's suggestion, Andrew Kennedy's work, the same work F# ships as units "
            "of measure. And it wasn't the first of his pointers to land. His call-out of Wadler's 'Theorems for "
            "Free' years earlier is what started all of this for me: the idea that a type can hand you a proof you "
            "never had to write. So the departure didn't begin as a rejection of F#. It began as two of Don Syme's "
            "suggestions, taken seriously. Where I took them is mine to answer for, not his.\"\n\n"
            "The last clause is load-bearing: pointers are not endorsement, and the room must not leave thinking you "
            "claimed one.\n\n"
            "ERASURE HORIZON, the fair-to-F# version, worth having ready: Clef erases dimension too, eventually, as a "
            "zero-cost abstraction. The difference is the horizon: after the structure has informed widths, "
            "representations and obligations, not before. Erasure at the IL boundary was the right call for the CLR."
        ),
    )

    d.bullets(
        "Two directions that had never met",
        [
            "**The theory.** Dimensional types as a **distinct** system is Kennedy's position, not just his implementation. In recent correspondence Don Syme affirmed it for HM-class languages: dimensions stay their own system rather than a corner of dependent types, because automatic generalisation is the thing you cannot afford to lose.",
            "**The engineering record, found separately.** Ada's derived types and VHDL's physical types have carried dimension and range through compilation and synthesis for forty years, in flight software, engine controllers and silicon. There the information does double duty: correctness checking and synthesis guidance. That is exactly the double duty DTS asks of it.",
        ],
        lead="The position, once taken, was confirmed from two directions that had never met.",
        foot="The engineering confirmation carried as much weight as the theory.",
        size=15.5,
        note=(
            "THE SPOKEN BEAT (~30 s, out of this slide's existing dwell, not new time): \"When I concluded dimension "
            "had to be its own system rather than a corner of dependent types, confirmation came from two directions "
            "that had never met. Don Syme affirmed Kennedy's position to me directly: for an HM-class language, keep "
            "dimensional types distinct, because automatic generalisation is what you can't afford to lose. And when "
            "I went looking for precedent in engineering practice, it was already there: Ada and VHDL have carried "
            "dimension and range through to synthesis for decades, in flight software and engine controllers, doing "
            "double duty as correctness check and synthesis guidance. The theory and the engineering record agree, "
            "and they were never talking to each other. The engineering half weighed as much with me as the theory.\"\n\n"
            "THE QUIET HOOK, AND KEEP IT QUIET: Ada and VHDL are the dog whistle for the high-reliability crowd. "
            "People who write for airframes and engine controllers hear their own lineage named without being "
            "pitched at. Do NOT say DO-178C or ISO 26262 out loud: naming the standard is pitching, naming the "
            "ancestry is kinship. Certification vocabulary lives in Q&A prep, hedges attached.\n\n"
            "DISCIPLINE ON THE CORRESPONDENCE: paraphrase only. It is private correspondence, so no verbatim words "
            "on a slide or spoken as a quotation without his explicit OK. Pointers are not endorsement.\n\n"
            "The identity sentence, if the type-theory people want one: \"This is not HM with units bolted on. F# had "
            "to grant exceptions around Kennedy's system: null arriving from C#, obj and boxing, casts that assert "
            "rather than know. And what the exceptions didn't take, the IL boundary did: the effects of the check "
            "survive, the structure is erased, because the CLR has no place to put it. Clef removes the exceptions "
            "and moves the erasure horizon.\"\n\n"
            "Public artifact carrying the Ada/VHDL argument: \"Doubling Down on DMM and DTS\" on clef-lang.com. "
            "Point the room there rather than expanding on stage."
        ),
    )

    d.table(
        "The thread ends in memory",
        ["link", "determines"],
        [
            ["dimension", "the range a value can take"],
            ["range", "numeric representation"],
            ["representation", "word width, memory footprint"],
            ["footprint, plus escape", "allocation strategy"],
        ],
        widths=[0.34, 0.66],
        lead="Dimension sits at the head of a chain, and each link consumes the one before it.",
        foot="Follow it to the end and the units thread is a **memory management** thread. **Memory safety was job one.**",
        note=(
            "One ramp word before the table: ESCAPE is whether a value outlives the function that created it. That "
            "classification is what turns a footprint into an allocation decision.\n\n"
            "The spoken line, and it is the honest history: \"Kennedy's types are about physical meaning. But look at "
            "what dimension buys the compiler. Dimension bounds range. Range selects representation. Representation "
            "fixes width and footprint. Footprint plus escape decides allocation. Dimensional types led me to "
            "deterministic memory management: that is the direction this framework was designed in, and it is why "
            "memory safety was job one, arranged from the start to be a foregone conclusion.\"\n\n"
            "That direction is why the whitepaper reads the way it does: Dimensional Type Systems and Deterministic "
            "Memory Management, one paper, in that order.\n\n"
            "CLAIMS HEDGE rides along: the chain as stated is the design and the motivation. What runs today is the "
            "deterministic tail (both demos execute with no GC, no managed heap, no runtime) and the close's roadmap "
            "names units-through-the-lowering as the acid test still ahead. If asked how much of the dimensional "
            "head runs, answer plainly."
        ),
    )

    # ============================================================== ACT II ===
    d.section = "ACT II  ·  THE PLANKS"
    d.timing = "0:16:30–0:32:30"
    d.divider(
        "Act II: The Planks and the Waterline",
        "Which planks were replaced, and what forced each one?",
        "0:16:30–0:32:30   ·   16 minutes",
        note=(
            "Two disciplines govern this act.\n\n"
            "1. EVERY PLANK GETS A FORCING FUNCTION. Not \"we improved it\": here is the thing that could not be "
            "done, and here is what had to change. A replacement without a forcing function sounds like "
            "restlessness. With one, it sounds like engineering.\n\n"
            "2. SORT BY THE WATERLINE, NOT BY CHRONOLOGY. The audience cares about which parts they would touch and "
            "which parts they would never see."
        ),
    )

    d.table(
        "A ship has a waterline",
        ["part", "what it is", "what happened to it"],
        [
            ["**Masthead**", "what the ship declares itself to be", "**rebuilt entirely**: concurrency"],
            ["**Above the waterline**", "the planks you can see and touch", "**same shape, new wood**"],
            ["**Below the waterline**", "what actually moves the ship", "**nothing survived**"],
            ["**The rudder**", "the handle you grab, and the blade you don't", "**handle same, blade new**"],
        ],
        widths=[0.24, 0.38, 0.38],
        lead="Before the plank list, give them the anatomy. This is the frame the act hangs on.",
        note=(
            "Every plank was replaced. The distinction is HOW: \"Above the water I replaced the planks with planks of "
            "the same shape. You'd recognize the vessel and you could sail it. But look closely and you can see it "
            "isn't the same wood. Below the water, nothing survived at all.\"\n\n"
            "THE RULE THAT KEEPS YOU OUT OF TROUBLE ALL HOUR: put every comparison at the depth it actually lives at.\n"
            "  above the waterline -> F#: syntax, the handle, ergonomics -> warm, lineage-respecting\n"
            "  below the waterline -> Rust: what the analysis can see -> technical, evidence-led\n"
            "  masthead -> nobody, really -> it is its own thing\n\n"
            "F# above, Rust below. Comparing F# on below-water properties is a category error and it reads as "
            "ungracious to a room that partly came for F#."
        ),
    )

    # ---- the ship sequence, eight frames, one image -----------------------
    ship_labels = {
        1: "async + agents",
        2: "**F# surface**",
        3: "`MailboxProcessor`",
        4: "F# Compiler Services",
        5: "Firefly",
        6: "F\\* alongside",
        7: "**the handle you grab**",
        8: ".NET thread pool",
    }
    seq_note_head = (
        "THE SHIP SEQUENCE. One image, eight slides, only text moves. The hull is identical on every frame by "
        "construction: cross-fade the TEXT only, about 400 ms, and never animate the ship. Any motion undercuts the "
        "\"it did not change\" point.\n\n"
        "Label 7 (the handle you grab) never fades. It is the punchline of the close and must be on screen unchanged "
        "from frame 0 to frame 6.\n\n"
    )
    d.ship(
        "Frame 0: the 2025 ship",
        dict(ship_labels),
        changed=(),
        sub="Introduce the anatomy. Say the waterline out loud before any label lands.",
        note=seq_note_head + "\"This is the ship I showed you last year.\"",
    )

    ship_labels[2] = "**Clef**"
    d.ship(
        "Frame 1: above the waterline",
        dict(ship_labels),
        changed=(2,),
        sub="Cross-fade label 2 only.",
        note="\"Same shape. New wood. If you write F#, you'd still know how to sail her, but look closely and it "
        "isn't the same plank.\"",
    )

    ship_labels[4] = "**CCS + Baker → PSG**"
    d.ship(
        "Frame 2: the front end",
        dict(ship_labels),
        changed=(4,),
        sub="Cross-fade label 4.",
        note="\"A syntactic type can't tell you a bit width.\"",
    )

    ship_labels[5] = "**Composer: nanopass, witnessed lowering**"
    d.ship(
        "Frame 3: the middle end",
        dict(ship_labels),
        changed=(5,),
        sub="Cross-fade label 5.",
        note="\"The middle end stopped being plumbing and became the product.\"",
    )

    ship_labels[6] = "**obligations carried in-band**"
    d.ship(
        "Frame 4: verification",
        dict(ship_labels),
        changed=(6,),
        sub="Cross-fade label 6.",
        note="\"It didn't disappear. It got cheaper.\"",
    )

    ship_labels[1] = "**thunk · lazy · flat closures · Incremental<'T> · cold by default**"
    ship_labels[8] = "**the braid: DCont + INet**"
    d.ship(
        "Frame 5: the masthead and the rudder blade",
        dict(ship_labels),
        changed=(1, 8),
        sub="Cross-fade 1 and 8 together. The biggest single change, and it lands last.",
        note="\"The masthead is what a ship declares itself to be. That's the part I rebuilt entirely. And the "
        "rudder: you grab the same handle. What it's connected to is nothing like F#.\"",
    )

    d.ship(
        "Frame 6: the handle",
        dict(ship_labels),
        dim_all_except=7,
        sub="No cross-fade. Dim every label except 7, which stays full. Every plank replaced. One year.",
        note="\"That label has been on screen since the first frame. It's the only thing I didn't change, and it's "
        "the only part you'd have your hands on.\"\n\nFrame 6 is the natural companion to the struck-through "
        "anatomy table in the close. Show the table, then the ship. The table is the accounting. The ship is the "
        "point.",
    )

    d.holder(
        "GRAPHIC  ·  SHIP FRAME 7",
        "She leaves the dock",
        "The payoff, and the only frame where the image changes   ·   NEVER CUT",
        "Same hull, cradle masked out. Nothing else moves. Waterline now reads as water rather than a reference "
        "line. All labels off.\n\nCaption: The planks were replaced so she could sail.",
        label_fill=TEAL,
        note=(
            "This is the whole talk in one image change, and it is why the hull was never animated before now: six "
            "frames of NOTHING MOVING make the payoff land.\n\n"
            "\"Here's the thing about the Ship of Theseus. Everyone remembers the paradox and forgets why the ship "
            "was preserved in the first place: because it kept being sailed. Planks get replaced because a vessel is "
            "in service. If we're arguing about whether it's the same ship, we're both standing on the dock.\"\n\n"
            "Then straight into ThreeBody: this frame is its setup, not a conclusion.\n\n"
            "MECHANICALLY: the cradle must be its own layer or a clean masked region. If it overlaps the hull lines, "
            "masking leaves holes in the planking.\n\n"
            "IF SHORT: the sequence collapses to three frames, 0, 5 and 7. Frame 7 is the one that never gets cut: "
            "without it the sequence resolves into the paradox, which is exactly the reading the talk rejects."
        ),
    )

    d.bullets(
        "Above The Water Line",
        [
            "ML-family syntax, Hindley-Milner inference",
            "Algebraic data types, computation expressions",
            "`let mutable`, `while`, arrays: **multi-paradigm, functional and imperative**",
            "The actor handle: spawn, post, reply",
        ],
        foot="If you have written a program with `MailboxProcessor`, you already encountered the center of Clef",
        note=(
            "State it as a design commitment, not inertia: \"I didn't want you to learn a new way to hold the "
            "tiller. Don Syme put MailboxProcessor into F# as a nod to Erlang, and that handle is good. I kept its "
            "shape.\"\n\nCode sidebar follows: the actor computation expression."
        ),
    )

    d.holder(
        "CODE SIDEBAR",
        "The actor handle",
        "Show live in the editor. Roughly 6 lines.",
        "handleOrder: an `actor { ... }` computation expression with `PostAndReply`.\n\n"
        "The point being made: if you have written MailboxProcessor, your muscle memory transfers intact.",
        label_fill=TEAL,
        note="Keep this to fifteen seconds. The slide before it made the claim; this is the evidence. Do not read "
        "the code aloud line by line.",
    )

    d.bullets(
        "...but the wood is different, and you can see it",
        [
            "**No nulls.** Everything optional is `option`. No `null`, no `Unchecked.defaultof`, no `isNull` guard. Carried by the **flat closure** representation, the same choice that serves the concurrency substrate.",
            "**No OO, including the \"O\" in OCaml.** No classes, no inheritance, no object system. Which means **no blind up-cast or down-cast**: no boxing round-trip.",
            "**Inference is less noisy**: the type universe is native rather than syntactic.",
            "**And there are trade-offs (or trades up).** Dimensional types mean `Fidelity.Physics` and its kin are not decoration. Establishing the dimensional context is part of writing the program.",
        ],
        lead="Four visible departures from F#, F\\* and OCaml alike:",
        size=15,
        note=(
            "The no-null / no-cast pair is the slide the F# people will react to most. Two costs they pay daily, "
            "gone, and gone BECAUSE of a representation choice below the water, not because of a lint rule.\n\n"
            "If the type-theory people push on \"inference is better\", the frame to name: not HM with units bolted "
            "on, but a Kennedy-based universe with the exceptions removed, where the design effort went into "
            "preserving automatic generalisation and decidability. Act I's triangulation slide planted this. Here it "
            "is the absences doing the arguing."
        ),
    )

    d.holder(
        "CODE SIDEBAR",
        "The target as library, not a pragma",
        "Show live. `open Fidelity.Platform...ArtyA7_100T.Prelude` and the `[<HardwareModule>]` record.",
        "The board is an `open`. The hardware design is a **record** with three fields.\n\n"
        "Dwell fifteen seconds. This pre-loads Act III so HelloArty needs less setup.",
        label_fill=TEAL,
        note=(
            "\"That's the FPGA design. It's a record with three fields. The board is a module you open. There is no "
            "hardware syntax here because hardware isn't a syntax: it's a target.\""
        ),
    )

    d.holder(
        "PLACEHOLDER  ·  FARSCAPE",
        "Meeting C where it lives",
        "Neither desktop demo exists without this",
        "Farscape reads a C header and writes the Clef bindings.\n\n"
        "Candidate for the frame: a header beside its generated declarations, or the pipeline from clang parse "
        "through to rendered Clef.",
        label_fill=TEAL,
        note=(
            "WHY IT IS IN THE TALK: HelloWayland reaches Wayland, GBM, DMA-BUF and resvg. WrenHello reaches GTK3 and "
            "WebKitGTK. Neither program would exist without generated bindings, and until now the talk never said "
            "where they came from.\n\n"
            "THE MECHANISM IS THE POINT, and it is an ML-family inheritance rather than an invention: clang does a "
            "two-pass header parse, XParsec parser combinators decompose the C type declarations and the macro "
            "values, active patterns give structural decomposition at the match sites, a catamorphism folds over the "
            "declaration type so one traversal serves typedef extraction and code generation alike, and generation "
            "produces a typed AST that gets rendered, rather than strings getting concatenated.\n\n"
            "The spoken version: \"Metaprogramming is one of this family's oldest strengths, and I use it without "
            "hesitation to meet hosted environments where they already are. A C header goes in. Type-safe Clef "
            "declarations come out. That is how both desktop demos reach the libraries your operating system "
            "already ships.\"\n\n"
            "SCOPE GUARD, and say it before someone raises it: this does not contradict the whole-program slide in "
            "Act III. The libraries are the platform's, and every desktop and GPU program on earth links them. The "
            "claim there is that there is no host language and no runtime above them, not that there is no C in the "
            "address space.\n\n"
            "DESIGN REACH, one clause only, no demo attached: the same generator points at SVD and CMSIS-Device "
            "descriptions to lift a microcontroller's register map, which is the direction where the C layer stops "
            "being needed at all. Say it as intent. The FPGA is the hardware you are demonstrating today and that is "
            "enough hardware for one talk.\n\n"
            "STATUS: Farscape runs and generates bindings, and its own README calls it early and subject to breaking "
            "changes. The close already frames it as phase one of the BAREWire bridge, meeting C and C-hosted "
            "environments where they are. Do not claim more than that here."
        ),
    )

    d.table(
        "The four hull planks",
        ["2025", "2026", "forced by"],
        [
            ["F# surface", "**Clef**: own grammar and semantics", "dimension must survive lowering"],
            ["F# Compiler Services", "**NTU + PSG**", "`SynType` cannot describe a native type"],
            ["Firefly", "**Composer**", "the middle end became the pivot"],
            ["F\\* alongside (and as pre-amble)", "**obligations carried in-band**", "proofs must ride the lowering"],
        ],
        widths=[0.26, 0.38, 0.36],
        note="Each row gets its own forcing function on the slides that follow. Do not linger here: this table is "
        "the map, not the territory.",
    )

    d.bullets(
        "Plank 1: the type universe",
        [
            "`int` is a name. On its own it does not say what range the value takes, or what dimension it is in.",
            "A syntax tree carries names. That is what a syntax tree is for.",
            "For CPU codegen the gap never surfaces. The machine word absorbs it.",
            "For an FPGA it surfaces on the first line. A **width** has to come from somewhere, and range and dimension are the only place it can come from.",
        ],
        lead="A width is a fact about range and dimension. A type name is not.",
        foot="So the types carry those facts natively. That is the Native Type Universe.",
        note=(
            "KEEP THIS FLAT. An earlier version of this slide listed what F# Compiler Services does not know. That "
            "puts F# below the waterline and beats on it, and FCS was never trying to carry range and dimension, so "
            "criticizing it for that compares it on ground it never contested. This room came partly for F#.\n\n"
            "State the requirement and let the requirement do the work: the compiler has to emit a bit width, a "
            "width follows from range and dimension, so the type has to carry range and dimension. None of that is "
            "a complaint about anyone.\n\n"
            "Chronology matters and it is the honest story: the surface syntax was the last thing to change, not the "
            "first. The type universe changed because the hardware demanded a width, and the language followed the "
            "type universe."
        ),
    )

    d.bullets(
        "Plank 2: two graphs, not one",
        [
            "Control flow lowers toward LLVM. Data flow lowers toward GPU and FPGA.",
            "A pipeline with only control flow cannot express the second. The **PSG** carries both in parallel.",
            "**And the thing that builds it has a name: Baker.** CCS and Baker are a nanopass front end (elaboration and saturation) producing a PSG that is witnessed and lowered to MLIR.",
            "Three layers of combinator: primitives, patterns, recipes.",
        ],
        cut="CUT #4",
        note="Painful to cut, because it is the intellectual core of plank 2, but Act III demonstrates its "
        "consequence, and a demonstrated consequence beats an explained mechanism.",
    )

    d.holder(
        "GRAPHIC",
        "Fan out, fold in",
        "Discovery nanopass → Saturated PSG",
        "Draw the fan-out diagram here. Discovery nanopass at the top categorizing by collection type, three "
        "workers side by side, folding back into one saturated PSG.",
        label_fill=TEAL,
        note=(
            "Saturation has a fold at two levels, and the duality is not a coincidence. Combinator level: foldRight "
            "and foldLeft BUILD PSG sub-trees. Orchestration level: the saturation pass IS ITSELF a fold over "
            "decomposition sites.\n\n"
            "\"The compiler folds its results back in through a MailboxProcessor, the same actor construct the "
            "language hands you. It's written in the idiom it compiles.\"\n\n"
            "STATUS CLAUSE, unprompted: \"The PSG and Baker are built and running: that's what produced both demos. "
            "MULTI-THREADED saturation is what those three properties are for; the primitives are in place and it "
            "isn't settled yet.\""
        ),
    )

    d.table(
        "Three properties make that safe",
        ["property", "why it holds"],
        [
            ["**disjoint sites**", "each application is a unique node; workers never compete"],
            ["**additive results**", "workers produce *new* nodes: no mutation of existing structure"],
            ["**commutative merge**", "apply order does not matter, up to node-ID assignment"],
        ],
        widths=[0.3, 0.7],
        lead="They are the same three that make anything safely parallel.",
        note="Keep it to one beat. The properties are the justification for the fan-out, not a lecture on "
        "parallelism.",
    )

    d.bullets(
        "The feedback loop this is really for",
        [
            "**design time**: the analysis that flags a deep combinational chain arrives while you type, not after synthesis",
            "**the build cycle**: when a change reaches the lower strata of the middle and back ends, you re-derive what moved",
        ],
        lead="The prize is **incremental compilation scope**, not throughput: recompiling the region a change "
        "actually touched, rather than the program.",
        foot="Status: **designed and being built, primitives in place.**",
        note=(
            "Flag the word, because you use it in two senses and someone will notice: \"Not Incremental<'T>: that's "
            "the language's cold half, at runtime. This is incrementality in the COMPILATION SCOPE sense. Same "
            "instinct at a different level: only recompute what changed.\"\n\n"
            "Do not let this borrow credibility from the demos."
        ),
    )

    d.bullets(
        "And a debt paid back the other way",
        [
            "**their fix**, for the resolution itself",
            "**incremental PSG updates**, for everything downstream of it",
        ],
        lead="The long-standing critique of F# was **slow type resolution**, a maturity gap in how the AST got "
        "built. That has recently been remedied in F#, and is going through its own vetting cycle now. "
        "**I plan to adopt it.** Two things get faster together:",
        note=(
            "This is the warmest beat available for the F# people in the room, and it is substantive rather than "
            "sentimental: \"The 'long shared edge' isn't just lineage. They fixed something I need, and I'm going to "
            "take it.\" Influence flowing back the other way is the strongest possible evidence that the break was "
            "technical, not personal.\n\nStatus: their work is in vetting. The adoption is planned. Say both."
        ),
    )

    d.bullets(
        "Plank 3: Composer",
        [
            "`CCS → PSG → Alex → MLIR → LLVM / ROCDL / CIRCT`. Three backends, one middle.",
            "**And I did not write two of them.**",
            "CIRCT is the hardware backend. MLIR-AIE is how AI-engine targets come into view. Neither is mine: both are part of their respective toolchain.",
        ],
        foot="What has been built is not a new backend but a new, flexible middle.",
        note=(
            "Say this out loud, because the room is quietly wondering how one person built a compiler that reaches a "
            "CPU, a GPU AND an FPGA:\n\n"
            "\"I want to be clear about what I actually built, because otherwise this sounds like more than it is. I "
            "built a middle end. The hardware backend is CIRCT: I didn't write a hardware compiler, I attached one. "
            "That's not a shortcut, it's the whole reason a small team can stand here with three substrates.\"\n\n"
            "This is the most credibility-positive thing you can say in Act II. Claiming less makes the rest "
            "believable.\n\n"
            "\"I said 'and beyond' last year and waved at Tenstorrent and CGRAs. This is what 'and beyond' actually "
            "required: not a new backend, a new middle.\"\n\n"
            "FORWARD-REFERENCE ACT III EXPLICITLY: \"I'll show you in twenty minutes why this has to be a graph. The "
            "FPGA demo produced a timing violation, and the offending path runs through three functions. A compiler "
            "that reasons one function at a time can't even see it.\"\n\n"
            "Triton relocates here per the capstone plan."
        ),
    )

    d.table(
        "Plank 4: what I kept from F\\*",
        ["kept from F\\*", "left behind"],
        [
            ["arbitrary bit-width selection", "dependent types"],
            ["**inference** over those widths", "the annotation burden they impose"],
            ["obligations discharged by SMT", "a separate syntax burden"],
        ],
        widths=[0.5, 0.5],
        lead="**Last year I told you this needed dependent types.** I presupposed the annotation overhead that comes "
        "with them. That turned out to be wrong, and being wrong about it is the most useful thing I learned this year.",
        note=(
            "This is the strongest \"progress report\" beat in the talk, because it is a correction rather than an "
            "achievement. Deliver it that way: \"If you were here last year, I stood on this stage and said you'd "
            "need dependent types for this. You don't. You need the widths and the inference. You don't need the "
            "annotation tax.\"\n\n"
            "Act I's triangulation is the ground under this beat. When it lands here, that slide is being cashed in.\n\n"
            "On resolution cost, keep it as design framing and do not drill in. One sentence: \"The discipline is to "
            "choose obligations that live in fragments cheap enough to settle while you type, and largely without "
            "annotation.\"\n\n"
            "ONE CLAUSE OF HONESTY ATTACHED, EVERY TIME: \"the interval and bound tier discharges today; the "
            "wait-for tier is designed and I'm building it.\"\n\n"
            "OPTIONAL PROP (capstone plan): the two-tab still, HelloWorld.fst against HelloWorld.clef. All 17 lines "
            "of the .clef are the program; the .fst holds two program lines inside 26, and its interactive half is "
            "absent entirely because stating IO under contracts drags in effect machinery."
        ),
    )

    d.holder(
        "CODE SIDEBAR",
        "The obligation rides the lowering",
        "Show live: the real `storage_hello` scope from `09_obligations.mlir`",
        "Real output from this build, not an illustration.\n\n"
        "The diagnostic and the proof become the same object.",
        label_fill=TEAL,
        note=(
            "Per the capstone plan, replace the illustrative tier2.acyclic_wait block with the real storage_hello "
            "scope, including the origin comment and the declare_fun anchor line.\n\n"
            "FORWARD REFERENCE, mirroring the plank-2 promise: \"That block on screen is real output from this "
            "build. At the end I'll run the whole gauntlet: the same obligation discharged at design time and again "
            "at build time, certified, and re-proved against the linked binary, in about seven seconds.\"\n\n"
            "Accuracy: obligations are carried as smt-dialect IR emitted by the same middle end, not as MLIR "
            "attributes."
        ),
    )

    d.table(
        "It did not disappear. It got cheaper.",
        ["2025", "2026"],
        [
            ["dependent types", "**range as a refinement**, inferred"],
            ["a separate language to write obligations in", "obligations carried **in-band**"],
            ["verification as a phase", "verification as a **fragment choice**: intervals, bounds, rank functions"],
        ],
        widths=[0.44, 0.56],
        lead="If you saw the Firefly talk, the proof story was F\\*, dependent types, and Z3 running twice. Where did "
        "that go? It narrowed to 'decidable fragments' that are cheap to decide and confirm the properties that are "
        "important to safe code execution.",
        foot="Cheap enough to resolve in real time in the editor next to a type checker.",
        note="That narrowing makes it plausible to run AT DESIGN TIME rather than in a batch pass at the end. An "
        "obligation you deliberately kept inside a cheap fragment settles fast enough to sit in the editor next to a "
        "type error.\n\nCapstone plan compresses this table's dwell to the correction beat plus one sentence: it is "
        "funding two minutes of the close.",
    )

    d.holder(
        "PLACEHOLDER  ·  VERIFICATION DISCIPLINE",
        "No solver is load-bearing",
        "Z3, then cvc5, then Rocq. None of them mine, and none of them required",
        "One obligation, stated once, discharged by whichever tool is right for the job.\n\n"
        "Candidate for the frame: the same obligation shown in three hands, or the run output with the design-time "
        "and build-time columns side by side.",
        label_fill=TEAL,
        note=(
            "THIS IS A TRIBUTE, NOT A BOAST. The argument is about the field, not about this compiler.\n\n"
            "WHERE IT STARTED: memory safety, as the baseline. The thing that mattered was that it arrives with no "
            "additional work from the developer. The seventeen-line sample carries no assertion, no contract and no "
            "refinement, and nothing in that source names a property or a bound. The obligations are generated by "
            "observing the program, not by reading annotations. Liveness and deadlock freedom over concurrent "
            "programs are the next thing, and the honest clause rides along every time: the storage and bounds "
            "obligations discharge today, the wait-for tier is designed and I am building it.\n\n"
            "WHY THE TOOLS CHANGED: last year was F* with Z3. This year cvc5 discharges the same obligations, and "
            "the reason is not that one solver beat another. Z3 is optional in MLIR's SMT dialect and the "
            "solver-neutral exit is an SMT-LIB export, so the obligation is stated in a form no single tool owns. "
            "Rocq then reproves the memory map against the linked binary, which is a third party checking the "
            "result rather than the compiler grading its own work.\n\n"
            "THE CREDIT, and it is the point of the slide: the SMT dialect was built by the CIRCT people for "
            "hardware equivalence checking. They had no reason to care about an application language's proof "
            "obligations, and they left the opening anyway. That is what open design and principled engineering "
            "look like, and it is the same pattern as CIRCT and MLIR-AIE: someone builds a thing for a narrow "
            "purpose and it turns out to be general.\n\n"
            "VOCABULARY: say \"discharged at design time and re-discharged through the lowering\". Never \"dual-pass\".\n\n"
            "DO NOT SAY: \"verified binary\", \"proved memory-safe\", \"Rocq checks the certificates\", \"proves the "
            "compiler correct\", or a bare \"first\". Rocq reproves the memory map, and the scope is storage, layout "
            "and input bounds.\n\n"
            "IF RUST COMES UP, and it will: safe Rust guarantees the absence of data races and there is a "
            "machine-checked proof behind that guarantee. What it does not claim is progress, and the Rustonomicon "
            "lists deadlock first among the things Rust considers safe. Let their own documentation carry the point. "
            "Avoid the phrase \"true concurrency\" entirely: it already means non-interleaving semantics in the "
            "literature and the formal-methods people will hear a claim you did not make."
        ),
    )

    d.bullets(
        "A Voyage Beyond the BCL",
        [
            "F# is a superb language carrying a lifetime of compromises for .NET interop: an object system by adoption, `obj` and boxing, method overloading, properties, `null` arriving from the other side of a call. **That is all gone with Clef.**",
            "And the assembly model goes with it. .NET libraries ship **belt and suspenders**: the assembly carries everything the runtime might touch, so many of the assumptions of a runtime assembly mechanism fall away in this model.",
            "The PSG works in the other direction: the compiled graph is built from what the program actually **reaches**. Tree shaking is the nature of the graph compiler that only carries the components that are meaningful to the targeted program.",
        ],
        foot="**WrenHello is the number on stage**: a desktop application, UI welded in, 77 KB.",
        size=15.5,
        note=(
            "Say the generous version: \"Those compromises are why F# succeeded: they bought twenty years of "
            "ecosystem. I just don't have to pay for them, because I'm not going anywhere near that ecosystem's "
            "object model.\"\n\n"
            "You cannot remove null from a language that must accept it from C#. Its absence is why the planks above "
            "the waterline could change shape at all.\n\n"
            "THE TREE-SHAKING BEAT LANDS HERE, not at the demo. At 0:11 it was one plain sentence; this is where it "
            "gets its mechanism: \"Reachability over the program graph is the tree-shaker. Nothing rides along on "
            "suspenders.\"\n\n"
            "If pushed on fairness: .NET AOT trims, and trimming is real engineering. The difference is direction: "
            "subtract from everything, versus never add what is not demanded. Last year's 5.5 KB hello world was the "
            "same fact at smaller scale."
        ),
    )

    d.bullets(
        "The machinery under the hull",
        [
            "**The PSG, and hyperedges.** A relation can join more than two things at once: a value's lifetime, its sharing, its wait-for relationships are *multi-way* facts, represented as multi-way edges rather than decomposed into pairs that lose the joint constraint.",
            "**Nanopass infrastructure.** Many small passes, each with a precisely specified input and output language, instead of a few large translations.",
            "**Witness-oriented, Huet-style lowering.** Each rewrite carries its **witness**, the evidence that it preserved what it claimed to.",
            "**Proofs at multiple stages.** Front end *and* middle end. (with a final verification of the binary available)",
        ],
        lead="Four things doing the work nobody sees.",
        size=15,
        note=(
            "SAY THE BOUNDARY OUT LOUD: the PSG EXISTS and is what produced both demos. The JOINT CONSTRAINT "
            "RESOLUTION over the hypergraph (solving those multi-way edges together rather than one at a time) IS "
            "STILL IN DESIGN. That is the honest line between what you are showing and what you are building.\n\n"
            "Do not teach Huet, nanopass or hypergraphs here: you do not have the minutes and this room does not "
            "need them. Land one sentence: \"The compiler is a long series of small, witnessed rewrites rather than "
            "a few big translations. That is the only reason a proof can survive the trip.\"\n\n"
            "Point at the whitepaper for anyone who wants the real treatment."
        ),
    )

    d.table(
        "The dialects are the semantics",
        ["dialect", "built by, and for", "what I do with it"],
        [
            ["**DCont**", "Kang et al., **Carnegie Mellon**: WebAssembly stack switching", "the sequential strand, on every target"],
            ["**Inet**", "**Martín Coll**, Univ. of Buenos Aires: Lafont's interaction combinators", "the pure parallel strand, everywhere"],
            ["**SMT**", "**CIRCT**: hardware equivalence checking", "an application language's obligations, any target"],
        ],
        widths=[0.14, 0.47, 0.39],
        lead="MLIR is a **dialect framework**, not a monolith you build *on*. **I wrote none of these.**",
        foot="What *is* mine is the **duality**: computation expressions decompose into a DCont path and an Inet path.",
        size=13,
        cut="OPTIONAL",
        note=(
            "This is the slide that makes plank 4 and Act III the same argument. Optional and cuttable if you are "
            "behind, but if you have the ninety seconds, it is the most technically substantive minute in the talk.\n\n"
            "The decomposition is grounded algebraically: continuations form a MONAD, so the compiler may fuse and "
            "eliminate frames. Interaction nets form a SYMMETRIC MONOIDAL CATEGORY, so it may regroup and reorder "
            "freely.\n\n"
            "CREDIT, AND MEAN IT: \"Lattner built MLIR so its reach would be materially beyond his own grasp. That's "
            "credible engineering, and it's why there's room in it for dialects he never anticipated.\"\n\n"
            "Keep the generalization claim in its safe form: \"the only one I know of.\" NEVER upgrade it.\n\n"
            "If \"not upstream\" draws a question, answer it as a COMPLIMENT TO THE STEWARDSHIP, not as a defence: "
            "\"The LLVM Foundation is deliberately conservative about what lands. That's a big part of why MLIR is "
            "worth attaching to at all. Mine encode a concurrency model that isn't settled enough to defend in an "
            "RFC yet.\"\n\n"
            "\"Obligations that travel are the only kind that survive placement.\""
        ),
    )

    d.table(
        "The masthead",
        None,
        [
            ["**thunk**", "suspended computation as a first-class citizen"],
            ["**lazy**", "evaluation that has not happened yet is the normal case"],
            ["**flat closures**", "closures without environment chains: cheap to lower, cheap to move"],
            ["**`Incremental<'T>`**", "a dependence graph discovered from execution"],
            ["**cold by default**", "nothing computes until something downstream demands it"],
        ],
        widths=[0.26, 0.74],
        lead="Clef's masthead is **concurrency**. Five things were centralized underneath:",
        note=(
            "The flat-closure point has a concrete anchor worth using: \"There is an MLIR plugin in this build "
            "called flat-closure-lowering. That is not a metaphor: flat closure conversion is a pass in the pipeline "
            "that produced the demo you're about to see.\""
        ),
    )

    d.bullets(
        "Hot and cold",
        [
            "**Hot**: push. `Observable`. Events arrive whether or not anyone is ready. The producer sets the pace.",
            "**Cold**: pull. `Incremental<'T>`. Nothing computes until something downstream demands a value.",
        ],
        lead="Concurrency has two temperatures, and most languages only give the first one a model.",
        foot="The first incremental system most people ever touched was a **spreadsheet**.",
        note=(
            "The spreadsheet is the best on-ramp in the talk: everyone in the room has used one, and it makes "
            "\"cold\" concrete in five seconds. Use it before any vocabulary.\n\n"
            "Change one cell, dependents recompute in dependency order, nothing else recalculates. Nobody wrote a "
            "callback. No cell computed twice."
        ),
    )

    d.bullets(
        "An inheritance worth claiming",
        [
            "**Acar, Blelloch & Harper, POPL 2002**: adaptive functional programming, in Standard ML. Run once, record a dynamic dependence graph, propagate changes through just the affected region.",
            "**Jane Street's Incremental**, in OCaml: hardened into industrial machinery. It settled the vocabulary everyone uses: **observe, stabilize, cutoff.**",
            "**FSharp.Data.Adaptive**: the most direct inspiration to the Clef implementation.",
            "**Clef's `Incremental<'T>`**: the same inheritance, made *intrinsic* rather than supplied by a package.",
        ],
        size=15,
        note="Naming this lineage is credibility, not modesty. The people most likely to challenge you are the "
        "people who know Acar's thesis. Claiming the inheritance openly makes you one of them rather than a stranger.",
    )

    d.table(
        "The projection, or actors already draw this graph",
        ["actor system", "read cold"],
        [
            ["actor state", "a memoized node value"],
            ["message receipt", "an input change"],
            ["the behaviour", "the recompute function"],
            ["the web of actor references", "**the dependence graph, standing in memory**"],
        ],
        widths=[0.42, 0.58],
        lead="Read an actor system through Erlang-shaped glasses and you see mailboxes, supervision, delivery. Read "
        "the **same** system cold and a different structure surfaces.",
        foot="The incremental graph is a **projection** of the actor system onto the demand-and-validity axis.",
        note="Be careful and precise here: it is a projection, not an identity. The effectful residue is exactly "
        "what incremental computation cannot express, AND IT IS THE REASON THE THING IS AN ACTOR SYSTEM RATHER THAN "
        "A SPREADSHEET. Say that, or a sharp listener will say it for you.",
    )

    d.bullets(
        "Three things the mailbox has no seat for",
        [
            "**Demand**: nothing in a mailbox records whether anyone observes an actor's output. Under the projection, an effect-free actor nobody demands is *never dispatched at all*.",
            "**Cutoff**: actors forward regardless of whether derived state changed. A cutoff wakes no dependents when recomputation produces an unchanged value: **backpressure by equality.**",
            "**Order**: a stabilization pass dispatches the dirty, demanded fragment in dependency order, so a diamond computes once per wave. Mailbox order can compute it twice.",
        ],
        lead="Because unconditional delivery is the mailbox model, by design.",
        size=15.5,
        note="\"Backpressure by equality\" is the phrase that lands. Let it breathe.",
    )

    d.holder(
        "GRAPHIC  ·  DRAW THIS ONE",
        "The rudder",
        "The single best image in the talk",
        "Above the water: **the handle.** The same one F# gives you. Muscle memory transfers intact.\n\n"
        "Below the water: **the blade.** Nothing like F#'s. The compiler parts the braid: sequential effects to "
        "delimited continuations, the pure parallel fraction to interaction nets, then weaves them back.",
        label_fill=TEAL,
        note=(
            "The crossings are the compiler's burden, not the developer's.\n\n"
            "This is the sentence that unifies Act II with Act III: \"You grab the same handle. What it's connected "
            "to is completely different, and that difference is what lets the same tiller steer a CPU, a GPU and an "
            "FPGA.\""
        ),
    )

    d.table(
        "What did NOT change",
        None,
        [
            ["the *shape* of the syntax", "ML-family, inference, ADTs"],
            ["the *shape* of the handle", "actors, computation expressions"],
            ["the substrate", "MLIR"],
            ["**the thesis**", "describe the work; frame the backend in placing it"],
        ],
        widths=[0.36, 0.64],
        foot="Note the word doing the work in the first two rows. **Shape**, not substance.",
        note=(
            "The closing move of Act II, and it sets up the close: \"Every plank got replaced. Above the water I "
            "replaced them with planks of the same shape, so you'd still know how to sail her. Below the water "
            "nothing survived, and the masthead was rebuilt entirely. Now, does she float?\"\n\nStraight into Act III."
        ),
    )

    # ============================================================= ACT III ===
    d.section = "ACT III  ·  THE VOYAGE"
    d.timing = "0:32:30–0:44"
    d.divider(
        "Act III: The Voyage",
        "Does it still float, and how far?",
        "0:32:30–0:44   ·   11.5 minutes   ·   two demos, one claim",
        note="Two demos, one claim. Do not let them look like two features.",
    )

    d.statement(
        "The claim, before the demos",
        "The same function, with nothing in its source saying where it runs, compiled into a CPU binary and into a "
        "GPU code object. Then the same discipline again, one substrate further out, into synthesized hardware.",
        note="Say it before you show it. An audience that knows what to look for sees it. An audience watching a "
        "spinning logo sees a spinning logo.",
    )

    d.holder(
        "LIVE DEMO",
        "HelloWayland: CPU and GPU, side by side",
        "Switch 3 of 4   ·   slides → desktop   ·   0:32:30–0:41",
        "Two windows, side by side, same size. Identical image. Different plates.\n\n"
        "Left: Clef CPU (Driver: libc, x86-64).      Right: Clef GPU (Driver: ROCm, gfx1151).\n\n"
        "Drop fallback asset #1 (60 s loop) here.",
        note=(
            "Let it run silently for five seconds before you say anything. The logo tracks, the dots eclipse. Then: "
            "\"Those are two processes. One is walking every pixel on a single CPU core. The other is dispatching "
            "one GPU thread per pixel. The renderer is one file.\"\n\n"
            "OPS: do not set WAYLAND_DEBUG=1, it crashes the app inside libwayland's closure logger. GPU frame rate "
            "is vsync-locked to the panel: ~179 on the laptop, 60 on the 4K. Present from the laptop panel, or say "
            "the number out loud rather than showing it. CPU sits at ~5-6 fps and that is the point.\n\n"
            "If it will not launch: \"I've got this captured. Let me show you what it looks like running.\" Switch to "
            "fallback #1. Do not debug. Do not apologize twice."
        ),
    )

    d.holder(
        "CODE SIDEBAR  ·  THE MONEY SLIDE",
        "The one file",
        "Show live: `src/Gpu/Kernel.clef`, the entire device entry point, 12 lines",
        "The CPU build walks `Trace.pixel` in a loop. The GPU build dispatches it per thread.\n\n"
        "`Trace.pixel` contains no thread index, no memory-space qualifier, no launch primitive, no device "
        "intrinsic.\n\n"
        "**The two binaries differ by one line in a source list.**",
        note=(
            "This is the money slide of the talk. Show the two .fidproj files if the room is technical enough to "
            "want it (fallback asset #4 is the side-by-side screenshot).\n\n"
            "The contrast to name, WITHOUT NAMING VENDORS UNKINDLY, is that everywhere else the programmer writes "
            "the placement: a kernel decorator, a device context, a #pragma omp target, a parallel_for lambda. Here "
            "the build decides.\n\n"
            "The memorized sentence: \"This is one function definition. It's compiled into a CPU binary and into a "
            "gfx1151 code object, and it carries no annotation saying which: the build decides. As of my reading of "
            "the field this month, I don't know of another ML-family language that does that with no runtime "
            "underneath it.\""
        ),
    )

    d.holder(
        "CODE SIDEBAR",
        "And it is not pretty functional code",
        "Show live: the anchor loop from `Trace.clef`",
        "Mutable accumulators. `while` loops. Raw array indexing. Fixed-point integers: **no floats and no libm "
        "anywhere in that image.**",
        note=(
            "Deliver this as the anti-purity slide: \"A purist language could not have produced that picture. You "
            "cannot write a competitive raymarcher with no mutation and expect it to lower to a good kernel. Clef is "
            "multi-paradigm because the problem demanded it, and that imperative loop is exactly what crossed to the "
            "GPU unchanged.\"\n\n"
            "This also inoculates you against \"you're a functional purist who dislikes mutation\" in the Mojo "
            "exchange."
        ),
    )

    d.table(
        "Same picture, different clock",
        ["", "CPU", "GPU"],
        [
            ["upper dot eclipse", "1.36×", "1.36×"],
            ["lower dot eclipse", "2.00×", "1.99×"],
            ["eclipsed specular", "12/255", "13/255"],
            ["**frame rate**", "**~5 fps** (one core)", "**~179 fps** (vsync-locked)"],
        ],
        widths=[0.36, 0.32, 0.32],
        foot="The capability difference shows up in the **clock**, not the image.",
        note=(
            "This is the honest version of the CPU-vs-GPU story and it is more persuasive than a speedup number, "
            "because the images are measurably identical. The CPU is deliberately restricted to one core, same "
            "discipline as the shared step budget.\n\n"
            "If the GPU number reads 60: you are presenting through the 4K. Do not fix it live. Say \"That's "
            "vsync-locked to this projector. On the laptop panel it's 180.\""
        ),
    )

    d.holder(
        "LIVE DEMO",
        "HelloArty: one substrate further",
        "Switch 4 of 4   ·   desktop → board   ·   0:41–0:44   ·   same motion as the cold open",
        "Switch back to the board. It has been breathing this whole time.\n\n"
        "Digilent Arty A7-100T. Four green LEDs, sinusoidal chasing wave; RGB following a selected colour. "
        "Switches choose colour and master power. Buttons latch the cadence.\n\n"
        "Drop fallback asset #2 here.",
        note=(
            "Now answer the question you opened with: \"No Verilog. No VHDL. No hardware-specific syntax in the "
            "source until the backend. The compiler infers the bit widths and the machine classification from the "
            "Clef source.\"\n\n"
            "You already know from the cold open whether the board is alive, so this should never surprise you at "
            "0:41. If it is dead, use fallback #2 and keep the narration identical: the CLAIM is about the source, "
            "not about the LEDs.\n\n"
            "HELLOARTY IS OVER-PROVISIONED ON PURPOSE: eight slides against a three-to-six minute budget. Pick the "
            "three that fit the room you actually have. The spine is: exposed the violation, refuse to guess, you "
            "declare the policy. Keep \"you still have to know your domain\" and \"FPGA is where you can SEE it\" if "
            "the room is skeptical; keep the width/range and numeric-selection slides if it is technical."
        ),
    )

    d.holder(
        "CODE SIDEBAR",
        "The Mealy machine is ordinary Clef",
        "Show live: the `src/` tree, with `Shared/Contract.clef` highlighted",
        "`Shared/Contract.clef` is owned by neither program.\n\n"
        "`step` reads like an ML function and produces area-efficient CIRCT output.",
        note=(
            "The structural point, and the one that ties both demos together: an actor on a CPU and logic on an FPGA "
            "agree by construction, through BAREWire, because both compiled against the same contract. That is "
            "Liskov's conjecture (\"maybe we need languages that are a little bit more complete now so that we can "
            "write the whole thing in the language\") with a hardware boundary in the middle instead of a process "
            "boundary.\n\n"
            "CALL THE ACT I PLANT BACK BY NAME: \"You clicked this discipline at minute eleven: one contract file, "
            "owned by neither side, compiled by both. Same move here, and the boundary in the middle is now a clock "
            "domain instead of a WebView.\""
        ),
    )

    d.statement(
        "You still have to know your domain",
        "Every domain carries its own frame and its own irreducible burden. What a language can offer is not to "
        "remove that burden (nothing removes it) but to avoid **adding a second one on top of it**.",
        [
            "One consistent ML-family syntax spanning a CPU renderer, a GPU kernel and a Mealy machine is, plausibly, **as light as the varying burdens of domain specificity can be**.",
        ],
        note=(
            "Say this out loud while Behavior.clef is on screen, because the previous three slides have been making "
            "the compiler sound clever.\n\n"
            "This is a LOWER-BOUND claim, not a marketing one, and an experienced room will notice the difference: "
            "\"I want to be careful not to oversell this. Nothing here makes hardware design easy. You still need to "
            "know what you're building. What I'm claiming is narrower: that you shouldn't also have to learn a "
            "second language and a second toolchain to express it.\"\n\n"
            "It pairs with the sovereignty rule from numeric selection: a developer who names a precision and a "
            "range gets exactly that. The compiler assists. It does not pretend to know your domain."
        ),
    )

    d.statement(
        "Width comes from range, not the type name",
        "**The dimensional range is the input, not the dimension.** Knowing a value carries *meters* does not "
        "distinguish nanometers from astronomical units. Dimension establishes the **kind**. The concrete range "
        "establishes the **representation**.",
        [
            "An `int` that provably ranges 0-255 does not synthesize 32 flip-flops.",
        ],
        note=(
            "Bring Act I's units thread home: \"This is why the type universe had to change. A syntactic int can't "
            "tell you a width. A native type carrying range and dimension can.\" Plank 1's forcing function, "
            "discharged on stage.\n\n"
            "One clause of kinship for the hardware people, and it closes Act I's Ada/VHDL beat: \"VHDL has done "
            "this with physical types for decades. The new part is that it starts in an ML-family language and "
            "reaches every substrate.\""
        ),
    )

    d.table(
        "What the demo actually exposed",
        ["dimension", "question", "status"],
        [
            ["**spatial** (width inference)", "how many bits does each value need?", "solved"],
            ["**temporal** (combinational depth)", "how many chained ops between register boundaries?", "**the finding**"],
        ],
        widths=[0.28, 0.50, 0.22],
        lead="`Phase → triangle ramp → p × p → p × p × p → scale → subtract → PWM compare → LED`. At 100 MHz that "
        "critical path takes **12.635 ns**. A timing violation of **WNS = -2.635 ns**.",
        foot="Width inference was working *correctly*: registers narrowed to 31/20/11/13 bits. Not how **wide**. How **deep**.",
        note=(
            "LEAD WITH THE FAILURE: \"This little LED demo produced a real timing violation, and it taught me that "
            "width inference is necessary and not sufficient.\"\n\n"
            "An audience trusts a talk that shows its own counterexample far more than one that doesn't, and the "
            "aerospace people especially. Be honest here: it is a better story than \"it worked.\""
        ),
    )

    d.table(
        "Knowledge is power",
        ["", "who", "when"],
        [
            ["structural awareness", "**the compiler**", "early, at design time"],
            ["timing authority", "**the synthesis tool**", "late, post-route"],
            ["**the policy connecting them**", "**you**", "declared"],
        ],
        widths=[0.4, 0.3, 0.3],
        lead="What it **cannot** know: **the delay in nanoseconds.** Total path delay is roughly 60% logic and 40% "
        "routing, and routing is unknowable before physical placement. **So it declines to estimate.**",
        foot="What is inferred is the structure. What is declared is the constraint.",
        note=(
            "What the compiler CAN know with certainty, because they are structural graph facts: combinational "
            "operation depth between register boundaries; the source mapping back to the Clef expression that caused "
            "it; path classification, feedforward versus feedback.\n\n"
            "Building a delay model would mean modelling a downstream tool's optimization decisions: the same "
            "mistake as leaning on -O3 and calling the result your semantics.\n\n"
            "POLICY LADDER: warn (default) reports structural depth, Vivado reports WNS and writes the bitstream "
            "anyway. error: WNS < 0 blocks the bitstream. strict: WNS < margin blocks, and the margin is a PLATFORM "
            "PROPERTY.\n\n"
            "\"Clash takes the same position: the compiler generates clean RTL and the synthesis tool does timing. "
            "I'm not going to outguess Vivado.\"\n\n"
            "And the sovereignty line again, now on the temporal axis: \"You place the demand. If you declare that "
            "this machine must close timing, contravening it is a diagnostic error and the bitstream doesn't get "
            "written.\""
        ),
    )

    d.table(
        "...and this is why the compiler is a graph",
        ["property", "spans"],
        [
            ["value range → width, and numeric representation", "call boundaries"],
            ["combinational depth", "call boundaries"],
            ["lifetime, sharing, escape", "functions and actors"],
            ["wait-for edges → deadlock freedom", "actors"],
        ],
        widths=[0.6, 0.4],
        lead="**That path spans functions.** It runs through `Behavior.clef`'s helpers and out into `Program.clef`'s "
        "step. No function-local analysis can see it, not because the analysis is weak, but because the property is "
        "not local.",
        foot="Nanopass: a check that spans functions can be *stated at the right stage and validated over the whole graph*.",
        size=13.5,
        note=(
            "This is where Act II pays off. Do not rush it. \"I showed you a program graph in the abstract earlier. "
            "This is what it's for. The timing problem in a blinking-LED demo is a path property that crosses "
            "function boundaries, and a compiler that reasons one function at a time simply cannot compute it.\"\n\n"
            "THIS IS THE BELOW-THE-WATERLINE CLAIM, AND RUST IS THE ONLY FAIR COMPARISON. The borrow checker reasons "
            "one function at a time and the developer bridges the gap by hand with lifetime annotations. Here the "
            "analysis spans what the property spans. Make the point with the evidence you just showed, never as an "
            "assertion: \"here's a property that crosses three functions; a local view can't compute it\" beats \"our "
            "analysis is better\" every time.\n\n"
            "DO NOT MENTION F# ON THIS SLIDE. F# is the above-water comparison and it never attempted cross-boundary "
            "analysis of this kind. Raising it here compares it on ground it never contested."
        ),
    )

    d.table(
        "FPGA is a microcosm of visibility",
        ["target", "what the platform re-constrains to", "what decides it"],
        [
            ["CPU", "ordinary word-sized values", "`Fidelity.Platform` constraints"],
            ["**FPGA**", "**a bit width, and therefore area**", "Design-time inferred"],
            ["NPU (spatial), CGRA", "a representation tailored to the fabric", "Platform and design-time"],
        ],
        widths=[0.24, 0.5, 0.26],
        lead="The mechanism is **platform definition re-constraining values**, and it runs on every target.",
        note=(
            "This is the argument that makes HelloArty POINTED rather than a reach flex: \"I didn't build an FPGA "
            "feature. I built one mechanism, and the FPGA is just where it becomes visible, because on hardware, "
            "getting a width wrong costs you area and an hour of synthesis.\"\n\n"
            "Keep the demo deliberately tame. Switches and buttons make an LED chase credible and tangible. A "
            "flashier design would pull attention onto the hardware and away from the claim."
        ),
    )

    d.statement(
        "Numeric selection",
        "Both halves of one discipline: **representation follows from analyzed range, never from a target type "
        "name**, and an unanalyzable range is a reported error, never a silent default.",
        [
            "Width inference sizes an **integer** from its range. **Numeric selection** chooses whether a real is carried as a **posit**, an **IEEE-754 float**, or **fixed-point**, from the same analyzed range.",
            "The representation set is **per-target**. The range does not change. The menu does.",
        ],
        note=(
            "Two things to say and then move on, because this is the deepest water in the talk.\n\n"
            "\"Preservation of the representation is a design-time guarantee, not a runtime mechanism. Nothing "
            "re-selects while it's running, and if behaviour reaches the edge of the envelope, that surfaces as a "
            "loud, located condition rather than a silent precision collapse.\"\n\n"
            "And the ownership line: \"A developer who names a precision and a range gets exactly that. Explicit "
            "selection is sovereign over inference.\"\n\n"
            "STATUS CLAUSE, in passing: numeric selection is SPECIFIED. Width inference is what you are watching "
            "RUN. Do not let the spec borrow credibility from the bitstream.\n\n"
            "This is cut #2: the deepest water and the only forward-looking slide in Act III. Cut it before you cut "
            "anything that is running on screen."
        ),
    )

    d.bullets(
        "The entire program, in one language",
        [
            "Wayland protocol client (xdg-shell, `zwp_linux_dmabuf_v1`)",
            "GBM swapchain, DMA-BUF export via `gbm_bo_get_fd`",
            "resvg rasterization at the FFI boundary",
            "The glyph model, the SDF renderer, the shading",
            "The GPU code object",
            (2, ""),
            (2, "And the negative space: **no interpreter, no CLR, no managed heap, no GC.**"),
        ],
        lead="Nothing in these demos has a runtime host underneath it. HelloWayland is **all Clef**:",
        size=15.5,
        note=(
            "The closing distinction of Act III, and the strongest defensible claim in the talk: \"Performance-"
            "portability frameworks make a KERNEL portable. The program around it is still C++ or Python. There is "
            "no other language here. No interpreter, no CLR, no managed heap, no GC.\"\n\n"
            "The vendor driver (HIP) is linked because every GPU program on earth links one. SAY THAT BEFORE SOMEONE "
            "ELSE DOES.\n\n"
            "If WrenHello comes up, the distinction is deliberate and worth saying: WrenHello is the bridge posture, "
            "another ecosystem kept on the far side of a contract, which is what a bridge is for. HelloWayland is "
            "the no-host-language claim. One demo shows the seam, the other shows there does not have to be one."
        ),
    )

    # ================================================================ CLOSE ==
    d.section = "CLOSE"
    d.timing = "0:44–0:55"
    d.divider(
        "Close: Is It the Same Ship?",
        "So is it the same ship?",
        "0:44–0:55   ·   11 minutes   ·   answers the question planted in Act I",
    )

    d.table(
        "The whole ship, struck through",
        ["", "~~2025~~", "2026"],
        [
            ["masthead", "~~eager up-front~~", "thunk, lazy, flat closures, `Incremental<'T>`, cold-by-default"],
            ["above water", "~~F# surface~~", "Clef: same shape, new wood"],
            ["below water", "~~FCS · Firefly · F\\*~~", "PSG · nanopass · witnessed lowering · proofs both ends"],
            ["rudder handle", "`async`", "**`MailboxProcessor`** (DCont/INet)"],
            ["rudder blade", "~~.NET thread pool~~", "the braid: DCont + INet"],
        ],
        widths=[0.16, 0.3, 0.54],
        foot="Every plank replaced. One year.",
        size=13,
        note=(
            "NEVER CUT.\n\n"
            "Let it sit for a beat. Someone in the room is about to feel that last year's talk was invalidated. The "
            "next slide is for them.\n\n"
            "Note the one row that is NOT struck through, and point at it: \"That's the only thing you'd have your "
            "hands on. It's the only thing I didn't change.\"\n\n"
            "Then show ship frame 6, which is this table as a picture. The table is the accounting. The ship is the "
            "point."
        ),
    )

    d.statement(
        "The question you are expecting",
        "*Is it still the same ship?*  **It is the wrong question**, and noticing that is the point of the title.",
        [
            "That question is asked **standing on a dock, about a boat that has not left dry dock.** It is philosophy about an object at rest.",
            "The actual ship of Theseus was preserved for one reason: **it kept being sailed.** A ship that never needs a plank is a ship in a museum.",
        ],
        note=(
            "This is the turn, and it should land as a small surprise because you promised it in Act I and then "
            "spent forty minutes looking like you were going to answer the other way.\n\n"
            "\"I said at the start I'd argue this was the wrong question. Here's why. Every plank on that list got "
            "replaced for exactly one reason: so she could keep sailing. If we're arguing about whether it's the "
            "same ship, we're both standing on the dock.\"\n\n"
            "CAPSTONE PLAN: this slide now ends on the pivot into the HelloProof demo rather than resolving by "
            "itself. Ship frame 7 (she leaves the dock) belongs in this stretch."
        ),
    )

    d.holder(
        "CAPSTONE  ·  SETUP",
        "Same sailor, new ship",
        "0:46–0:47   ·   last year's program, full-screen, 17 lines, zero annotations",
        "The enter-your-name program from the 2025 talk, unchanged and unannotated.\n\n"
        "Pending: this section lands only when the capstone APPLY pass goes in. Delete these three slides if "
        "HelloProof stays out.",
        label_fill=TEAL,
        note=(
            "The bookend beat the close was missing: last year's little demo that asked for your name is the sample "
            "the whole gauntlet runs on. Zero annotations on screen is the point, and it is the payoff of plank 4's "
            "correction (\"you don't need the annotation tax\").\n\n"
            "OPTIONAL PROP: the two-tab still, HelloWorld.fst beside HelloWorld.clef. All 17 lines of the .clef are "
            "the program; the .fst holds two program lines inside 26, and its interactive half is absent entirely "
            "because stating IO under contracts drags in effect machinery."
        ),
    )

    d.holder(
        "CAPSTONE",
        "The gauntlet",
        "0:47–0:49   ·   embedded capture, narrated over the stages   ·   no input switch",
        "Recorded `./run.sh` at presentation resolution.\n\n"
        "Design-time obligations from the Program Semantic Graph, then the build-time re-discharge from lowered "
        "MLIR, certificates emitted, and the memory map independently reproved against the linked ELF.",
        label_fill=TEAL,
        note=(
            "SANCTIONED VOCABULARY: \"obligations discharged\", \"certificates emitted\", \"independently reproved "
            "against the binary's memory map\", \"I don't know of another\".\n\n"
            "BANNED ON STAGE: \"verified binary\", \"proved memory-safe\", \"Rocq checks the certificates\", "
            "\"proves the compiler correct\", bare \"first\".\n\n"
            "THE INVERSION, and it governs the whole segment: the external harness is the demo's escape hatch, and "
            "the architecture is graph-resident. In the full design the proofs are exercised in the PSG itself, the "
            "PSG carries the certificates, and liveness is incremental: a code change updates the graph and "
            "re-exercises exactly the affected obligations, continuously, under the Lattice LSP at design time. The "
            "stage excuse is \"first-phase proof of concept\", and the seven seconds is the full-rebuild ceiling, "
            "never the experience.\n\n"
            "Honest caveat if pushed: per-string obligations are ground constant facts; only layout and "
            "read-copy-bound are symbolic. Concede the structure, point at the two symbolic obligations, and say "
            "that the identity is the value."
        ),
    )

    d.statement(
        "The resolution, on the demo",
        "The same obligations, under the same names, discharged at design time and again from the lowered IR, with "
        "byte-identical anchors, and reproved against the binary.",
        [
            "Identity is not argued here. It is **checked**.",
            "The thesis has three verbs: **place, prove, lower.** Act III demonstrated two. This is the third.",
        ],
        note=(
            "Freeze on the summary frame. The resolution lands HERE, on the demo, not on a slide of prose.\n\n"
            "If \"grading its own homework\" comes up: the Rocq leg works from ELF bytes, the certificates are "
            "third-party checkable, and compiler correctness is SEQUENCED after self-hosting rather than renounced.\n\n"
            "If \"is that all it proves\" comes up: deliberate scope. This demonstrates that the CHANNEL exists, not "
            "that the theorem is large."
        ),
    )

    d.statement(
        "The thesis, unchanged",
        "Describe the work. Let the compiler place it, prove the placement, and lower it to whatever the silicon "
        "happens to be.",
        [
            "That sentence is a year old and has not moved. **Everything else was a plank.**",
        ],
        note="NEVER CUT. Per the capstone plan this slide is upgraded: place, prove and lower are now all three "
        "demonstrated rather than two demonstrated and one asserted.",
    )

    d.holder(
        "GRAPHIC  ·  MOST DESIGN EFFORT IN THE DECK",
        "And the renderer taught the same lesson",
        "Before and after, same scale: the beaded sphere chain against the cone envelope",
        "Primitives 403 → ~123. The defect gone at the root. The gradient *free*: it collapses out of the blend.\n\n"
        "If you can show the beaded render beside the cone render at the same scale, the audience closes the loop "
        "without you explaining it.",
        label_fill=TEAL,
        note=(
            "The swoop had visible beading: a chain of spheres, and the normal jumped wherever the nearest one "
            "changed. The obvious fix was MORE PLANKS: pack the spheres tighter. Denser sampling shortened the beads "
            "without ever removing them. The actual fix was to NAME THE FORM the model had always been describing: "
            "the swept-sphere envelope, a round cone.\n\n"
            "\"The beading was never a shading bug. It was a faithful report of something missing from the "
            "representation, and adding material could not fix it. That's what a good plank replacement looks like: "
            "you don't add wood, you find the shape.\"\n\n"
            "This slide is also the demo-failure absorber: if everything fails, fall back to the captures and spend "
            "the recovered time here."
        ),
    )

    d.table(
        "Negative cost of abstraction",
        ["the abstraction", "what it cost"],
        [
            ["Round cone = swept-sphere envelope", "-3× primitives, beading gone"],
            ["∂f/∂a = h: gradient collapses out of the blend", "gradient **free**"],
            ["Ellipsoid = sphere under a rotor and a scale", "generality at **zero** cost"],
            ["A body does not shadow what it is fused to", "-38 of 121 occluders, *and* correct"],
            ["Light-space candidate lists", "shadows cost **nothing measurable**"],
        ],
        widths=[0.62, 0.38],
        lead="Five times in one working session, naming the true structure made the program both **more correct and "
        "cheaper**. Not one was a trade.",
        size=13.5,
        note=(
            "State the mechanism or this sounds like a slogan: \"These were negative-cost because the abstraction "
            "WAS the true structure. The earlier code was paying to simulate a form it had not named. That is the "
            "whole bet, and it is why 'New Jersey wheels under an MIT frame' is not a joke.\"\n\n"
            "Cut #6, and only if you are truly against the wall: this is the intellectual payoff and losing it hurts."
        ),
    )

    d.table(
        "Where she is sailing",
        ["open item from this talk", "where it gets tested"],
        [
            ["joint constraint resolution over the hypergraph", "orbital state under multi-way constraints"],
            ["numeric selection: float vs **b-posit / quire**", "the precision story, at its limit"],
            ["placement across CPU · GPU · **NPU** · FPGA", "one workload, fanned across all four"],
            ["BAREWire across a boundary", "eBPF transport, off the host"],
            ["the obligation ledger, past Tier 2", "wait-for and deadlock obligations over the actor system"],
        ],
        widths=[0.52, 0.48],
        lead="The metaphor has one question left. The ship was rebuilt: **for what voyage?** **ThreeBody**, the third "
        "horizon.",
        size=13.5,
        note=(
            "Keep this to ninety seconds. Its job is to let the right people recognise their own problem and come "
            "find you afterward, NOT to explain ThreeBody. Say plainly that it is the third horizon and not a demo: "
            "\"None of this is running yet. This is where it's pointed.\"\n\n"
            "The capstone then reads as the first entries in a ledger the voyage grows."
        ),
    )

    d.statement(
        "One claim, for the people who will care",
        "Softening the force law is a legitimate *physical* choice for a **collisionless** system. It is the wrong "
        "choice for a **point-mass exactness** demonstration.",
        [
            "The honest alternative is not \"remove `h` and hope.\" It is **regularization**: the way celestial mechanics has handled close encounters for sixty years.",
            "**The proof of life:** run the simulation forward, then run it backward, and return to the initial conditions.",
        ],
        note=(
            "DO NOT CUT. It is a ninety-second slide and it is the single highest-yield ninety seconds in the talk: "
            "it makes the right people walk up to you afterwards.\n\n"
            "Everyone in that room who has done orbital work knows exactly what softening costs them, and knows that "
            "forward-backward return is the honest test. You do not need to explain either. Name them and stop.\n\n"
            "THE HAT-TIP IS GENUINE AND BELONGS HERE: \"The precision work behind this leans on John Gustafson's "
            "posit arithmetic and the quire, and on his direct guidance. The b-posit bounded-regime pathway is his.\"\n\n"
            "THEN THE ASK, EXPLICITLY, because implied invitations are not accepted: \"If that's your field, orbital "
            "mechanics, or anywhere else the precision is the problem rather than the throughput, come find me. I'd "
            "rather show you than describe it.\"\n\n"
            "THE WHY-NOW BEAT slots in here, about twenty seconds: December 2027, the EU Cyber Resilience Act starts "
            "requiring every product with digital elements sold there to demonstrate integrity and carry evidence. "
            "Honesty edge: the CRA requires integrity protection and technical documentation and NOWHERE requires "
            "proofs. \"Evidence of exactly this kind\" and \"demand for this kind of artifact\" stay on the right "
            "side of that line."
        ),
    )

    d.bullets(
        "And the bridge out",
        [
            "**.NET**, and Akka.NET in particular, where the actor vocabulary already lines up",
            "**TypeScript / JavaScript**: the Cloudflare and SPEC Stack work",
            "**Rust, C, C++, Go, Zig, Odin**, and any other low-level ecosystem",
        ],
        lead="BAREWire is the contract that survives the move, and it is meant to reach past this framework. "
        "Connectors planned, in rough order of intent:",
        foot="**Farscape is phase one of that**, already running: meeting C and C-hosted environments where they are.",
        cut="CUT: BRIDGE",
        note=(
            "Frame this as A BRIDGE, always. The point is that a team does not have to adopt anything to talk to "
            "something built this way, and that is genuinely the near-term value.\n\n"
            "If you are catastrophically behind, cut THIS slide and keep the softening one. You can extend the "
            "invitation in a sentence without the slide. The capstone plan removes it from the spoken order and the "
            "Farscape mention survives as a Q&A answer.\n\n"
            "WrenHello is the concrete FFI exhibit if it comes up: declared externs resolved by symbol name, the "
            "class of binding Farscape generates."
        ),
    )

    d.bullets(
        "What is next",
        [
            "**Lattice**: width inference and placement surfaced at design time, in the editor",
            "Units of measure as an acid test through the full lowering",
            "The wait-for tier: deadlock freedom as a discharged obligation",
            "BAREWire across the wire, not just across the boundary",
        ],
        lead="Honest, short, and no promises with dates.",
        note="Say plainly which of these are running and which are designed. The room will forgive a roadmap. It "
        "will not forgive a roadmap presented as a demo.\n\nCut #5 under the capstone plan: its wait-for line "
        "survives inside the capstone narration.",
    )

    d.table(
        "And the horizon the modularity opens",
        ["already attached", "what it buys"],
        [
            ["**CIRCT**", "the FPGA you saw breathing"],
            ["**MLIR-AIE**", "AI-engine targets"],
            ["**Triton** *(the idea, not the work)*", "attach to its MLIR lowering as a fresh backend"],
        ],
        widths=[0.38, 0.62],
        lead="Because backends are **adoptable rather than buildable**, the reachable set is larger than what I built.",
        foot="Five years ago the answer to \"can you reach that\" was *rewrite a compiler*. Now it is *attach to a dialect*.",
        note=(
            "Frame it as a DIRECTION, never as work in progress. The honest sentence: \"I haven't built that. I'm "
            "telling you it's contemplatable, and that it wouldn't be without MLIR's modularity.\"\n\n"
            "Tools like Unsloth do model fine-tuning through Triton, and Triton lowers through MLIR. Attaching to "
            "THAT lowering, rather than to the Python scaffold above it, would put fine-tuning inside the same "
            "discipline as everything else in this talk.\n\n"
            "This is also the most generous thing you say about MLIR all hour, and it belongs near the end.\n\n"
            "Per the capstone plan, Triton relocates to plank 3 and this slide leaves the spoken order if you are "
            "tight."
        ),
    )

    d.holder(
        "GRAPHIC  ·  FULL BLEED",
        "The tag: start anywhere",
        "clef-lang.com   ·   the Atlas and its smart search",
        "Put the Atlas on screen full-bleed. A force-directed map of the entire corpus: a couple of hundred nodes, "
        "colour-coded by kind, sized by centrality, edges where documents actually reference each other.\n\n"
        "It reads from the back of a room, and it says *there is a great deal here and it is connected* without a "
        "word of narration.",
        label_fill=TEAL,
        note=(
            "This is the last thing on screen before contact, and it is deliberately generous: the opposite of \"go "
            "read my 400-page spec.\"\n\n"
            "\"There's a lot behind this and I've spent an hour skimming the top of it. The site has an atlas over "
            "the whole corpus and search you can ask in plain language. Start wherever you're curious and go exactly "
            "as deep as you feel like. You don't have to commit to the whole journey to get something out of it.\"\n\n"
            "THE RHYME IS WORTH ONE SENTENCE, AND ONLY ONE. It is better noticed than explained: \"And yes, it's a "
            "graph. I've apparently got a type.\" Say it, let them smile, move to contact.\n\n"
            "OPTIONAL 20-SECOND LIVE SEARCH: type a REHEARSED query and let the synthesis land, 5 results in 258 ms "
            "with the sources named. Do not improvise the query on stage, and have the screenshot in position as the "
            "fallback. A search box that hangs is a worse ending than a still image."
        ),
    )

    d.section = "CONTACT"
    d.timing = "0:55"
    slide = d.new(footer=False)
    band = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0), Inches(0), Inches(0.34), Inches(H))
    rgb(band, ORANGE)
    band.line.fill.background()
    band.shadow.inherit = False
    d.logo(slide, W - 3.75, 2.22, 2.9)
    _, tf = textbox(slide, 1.5, 2.15, W - 5.6, 1.0)
    r = tf.paragraphs[0].add_run()
    r.text = "Thank you"
    r.font.size = Pt(44)
    r.font.bold = True
    r.font.name = FONT
    r.font.color.rgb = TEXT
    _, tf = textbox(slide, 1.5, 3.30, W - 5.6, 1.4)
    for i, (txt, col, sz) in enumerate(
        [
            ("Houston Haynes   ·   Braidpoint   ·   Asheville, NC", BODY, 19),
            ("braidpoint.tech   ·   clef-lang.com", ORANGE, 19),
        ]
    ):
        p = tf.paragraphs[0] if i == 0 else tf.add_paragraph()
        p.space_after = Pt(10)
        r = p.add_run()
        r.text = txt
        r.font.size = Pt(sz)
        r.font.name = FONT
        r.font.color.rgb = col
    _, tf = textbox(slide, 1.5, 5.05, W - 5.6, 0.5)
    r = tf.paragraphs[0].add_run()
    r.text = "QR codes: Clef site   ·   Fixed-Point Scaffolding preprint   ·   these demos' repos"
    r.font.size = Pt(13)
    r.font.name = FONT
    r.font.color.rgb = DIM
    notes(
        slide,
        "If you are at 0:55, take questions. If you are at 0:58, thank them and stop. Ending early is a gift nobody "
        "complains about. Ending late is the thing you did last year.\n\n"
        "THE ONE LINE TO LAND, IF EVERYTHING ELSE IS CUT: \"I replaced every plank in this ship over one year. It is "
        "still the same ship, because the ship was never the planks, and the renderer that proves it learned exactly "
        "the same lesson about a curve.\"",
    )

    # ============================================================= APPENDIX ==
    d.section = "APPENDIX  ·  NOT IN THE SPOKEN ORDER"
    d.timing = ""
    d.divider(
        "Appendix",
        "Held back for Q&A. Nothing here is in the spoken order.",
        "Delete before presenting, or keep past the contact slide",
    )

    d.table(
        "Checkpoint card",
        ["checkpoint", "you should be here", "if you are late"],
        [
            ["0:06", "Title done, Act I starting", "cut the lineage diagram"],
            ["0:11", "shared-edge slide up, WrenHello launching", "fallback #5 still plus one sentence"],
            ["0:16:30", "Act I done", "behind here means WrenHello overran: pay it back with cut #2"],
            ["0:32:30", "Act II done, switching to demo", "**cut Act II's PSG slide, not the demos**"],
            ["0:41", "HelloWayland done", "go straight to Arty"],
            ["0:44", "Arty done", "drop the numeric-selection slide"],
            ["0:55", "Finished", "-"],
        ],
        widths=[0.14, 0.42, 0.44],
        size=13,
        lead="**Write these on a card.** Not a mental note. A card, on the lectern.",
        note="The single most common way this talk goes long: answering questions during the talk. The move is warm "
        "and firm: \"Hold that. I've got a demo at the end that probably answers it, and if it doesn't, grab me "
        "right after.\" Say it the first time it happens and the room self-regulates for the rest of the hour.",
    )

    d.table(
        "Fallback assets, in position",
        ["#", "asset", "covers"],
        [
            ["1", "HelloWayland CPU + GPU capture, 60 s loop", "Wayland/ROCm failure on venue hardware"],
            ["2", "Arty board breathing, 30 s loop", "board, power, or capture-feed failure"],
            ["3", "Eclipse stills at -30°, 0°, +30°", "if motion does not read on the projector"],
            ["4", "Both `.fidproj` files side by side", "if live file browsing is too small to read"],
            ["5", "WrenHello counter + inspector round trip", "WebKitGTK or bridge failure at 0:11"],
        ],
        widths=[0.06, 0.44, 0.5],
        size=13,
        lead="A pre-rendered demo that nobody knows is pre-rendered beats a live demo that fails.",
        foot="Rehearse the sentence: *\"I've got this captured. Let me show you what it looks like running.\"*",
        note="Capture all of them at presentation resolution, on the machine you will present from, and put them in "
        "the deck IN POSITION, not in a folder you would have to find.",
    )

    d.bullets(
        "Held for Q&A",
        [
            "**Mojo / MAX**: three beats, credit then divergence then return to your own work. One axis only: bifurcation.",
            "**FFI and Farscape**: declared externs resolved by symbol name; Farscape generates that class of binding from C headers.",
            "**Certification**: designed with that world's constraints in mind, *not qualified for it*. Never name a standard from the stage.",
            "**Turion Space boundary**: name it before someone infers it.",
            "**\"I don't know\"**: as of my reading this month, here is what I believe, but I would want to check.",
        ],
        lead="Full worked answers live in `scaffold/qa-preparation.md`. These are the first sentences only.",
        size=15,
        note="Rehearse the FIRST SENTENCE of each: that is the part that determines whether you sound prepared or "
        "cornered.",
    )

    d.save()
    return d.n


if __name__ == "__main__":
    count = build()
    print(f"wrote {OUT} ({count} slides)")
