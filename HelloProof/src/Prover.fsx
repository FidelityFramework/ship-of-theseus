/// HelloProof: proof obligations for a compiled Clef program, dispatched twice.
///
/// Design time:  obligations are born in the PSG (with source positions) and the
///               compiler's own intermediates, emitted as SMT-LIB 2, discharged by cvc5.
/// Build time:   the SAME obligations, identity preserved, as `smt` dialect MLIR ops —
///               exported through mlir-translate --export-smtlib and discharged again.
/// Certificates: per-obligation Alethe proofs from cvc5, for independent re-checking.
///
/// Every fact below is READ from artifacts the compiler already emits (-k intermediates,
/// the linked ELF). Nothing is computed that the pipeline did not already know.
///
/// Refutation form throughout: each obligation is a named Boolean anchor;
/// we assert its definition and its NEGATION. `unsat` means the obligation HOLDS.

#r "../tools/composer/Thuja.dll"

open System
open System.IO
open System.Text
open System.Text.Json
open System.Text.RegularExpressions
open System.Diagnostics
open Thuja
open Thuja.Styles

let root = Path.GetFullPath(Path.Combine(__SOURCE_DIRECTORY__, ".."))
let sampleDir = Path.Combine(root, "sample")
let interDir = Path.Combine(sampleDir, "targets", "intermediates")
let binPath = Path.Combine(sampleDir, "targets", "helloworld")
let outDir = Path.Combine(root, "targets")
// certificates: the design-time (PSG) and build-time (lowering) sets live in
// separate directories (12 ids overlap by design: same obligations, two
// provenances), and the tree is rebuilt each run so no stale certs survive
let certRoot = Path.Combine(outDir, "certs")
let harnessCertDir = Path.Combine(certRoot, "build-time")
let compilerCertDir = Path.Combine(certRoot, "design-time")
Directory.CreateDirectory(outDir) |> ignore
if Directory.Exists certRoot then Directory.Delete(certRoot, true)
Directory.CreateDirectory(harnessCertDir) |> ignore
Directory.CreateDirectory(compilerCertDir) |> ignore

// ---------------------------------------------------------------- process helper
let run (exe: string) (args: string) : int * string * string =
    use p = new Process()
    p.StartInfo.FileName <- exe
    p.StartInfo.Arguments <- args
    p.StartInfo.RedirectStandardOutput <- true
    p.StartInfo.RedirectStandardError <- true
    p.StartInfo.UseShellExecute <- false
    p.Start() |> ignore
    let out = p.StandardOutput.ReadToEnd()
    let err = p.StandardError.ReadToEnd()
    p.WaitForExit()
    p.ExitCode, out, err

let must exe args =
    let code, out, err = run exe args
    if code <> 0 then failwithf "%s %s failed (%d):\n%s" exe args code err
    out

// ================================================================ 1. PARSE INPUTS

// ---- 07_output.mlir : emitted globals (name, storage, bytes) and views ----
// Build-time provenance is the LOWERED artifact: obligations in this file cite
// their 07_output.mlir line, the way design-time obligations cite the .fs line.
let mlirText = File.ReadAllText(Path.Combine(interDir, "07_output.mlir"))
let lineOfIndex (i: int) = (mlirText.Substring(0, i) |> Seq.filter ((=) '\n') |> Seq.length) + 1

type Global = { Name: string; Storage: int; Bytes: int[]; Order: int; Line: int }

let globals =
    Regex.Matches(mlirText, "memref\\.global \"private\" constant @(\\w+) : memref<(\\d+)xi8> = dense<\\[([^\\]]*)\\]>")
    |> Seq.mapi (fun i m ->
        { Name = m.Groups[1].Value
          Storage = int m.Groups[2].Value
          Bytes = m.Groups[3].Value.Split(',') |> Array.map (fun s -> int (s.Trim()))
          Order = i
          Line = lineOfIndex m.Index })
    |> Seq.toList

// content = bytes minus the trailing NUL, decoded as UTF-8
let contentOf (g: Global) =
    Encoding.UTF8.GetString(g.Bytes[.. g.Bytes.Length - 2] |> Array.map byte)

// view sizes and their cast lines:
// %v = memref.get_global @name ... memref.reinterpret_cast %v to offset: [0], sizes: [S]
let views =
    let lastGlobalOfVar = System.Collections.Generic.Dictionary<string, string>()
    let acc = System.Collections.Generic.Dictionary<string, int * int>()
    let lines = mlirText.Split('\n')
    for li in 0 .. lines.Length - 1 do
        let g = Regex.Match(lines[li], "%(\\w+) = memref\\.get_global @(\\w+)")
        if g.Success then lastGlobalOfVar[g.Groups[1].Value] <- g.Groups[2].Value
        let c = Regex.Match(lines[li], "memref\\.reinterpret_cast %(\\w+) to offset: \\[0\\], sizes: \\[(\\d+)\\]")
        if c.Success && lastGlobalOfVar.ContainsKey c.Groups[1].Value then
            acc[lastGlobalOfVar[c.Groups[1].Value]] <- (int c.Groups[2].Value, li + 1)
    acc

// ---- the linked ELF : section table, symbols, rodata bytes ----
let rodataAddr, rodataSize =
    let out = must "readelf" (sprintf "-SW %s" binPath)
    let m = Regex.Match(out, "\\.rodata\\s+PROGBITS\\s+([0-9a-f]+)\\s+[0-9a-f]+\\s+([0-9a-f]+)")
    Convert.ToInt64(m.Groups[1].Value, 16), Convert.ToInt32(m.Groups[2].Value, 16)

let glibcStamp =  // _IO_stdin_used: the C runtime's contribution to .rodata (crt1.o)
    let out = must "readelf" (sprintf "-sW %s" binPath)
    let m = Regex.Match(out, "([0-9a-f]{16})\\s+(\\d+)\\s+OBJECT\\s+GLOBAL\\s+DEFAULT\\s+\\d+\\s+_IO_stdin_used")
    if m.Success then Some (Convert.ToInt64(m.Groups[1].Value, 16), int m.Groups[2].Value) else None

let rodataBytes =
    let out = must "objdump" (sprintf "-s -j .rodata %s" binPath)
    [| for line in out.Split('\n') do
         let m = Regex.Match(line.Trim(), "^([0-9a-f]+) ((?:[0-9a-f]{2,8} ?){1,4})\\s")
         if m.Success then
             let hex = m.Groups[2].Value.Replace(" ", "")
             for i in 0 .. 2 .. hex.Length - 2 -> Convert.ToInt32(hex.Substring(i, 2), 16) |]

// locate each MLIR global's bytes inside .rodata, in emission order
let elfPlacement =
    let mutable cursor = 0
    [ for g in globals |> List.sortBy (fun g -> g.Order) do
        let idx =
            seq { cursor .. rodataBytes.Length - g.Bytes.Length }
            |> Seq.find (fun i -> Array.forall2 (=) rodataBytes[i .. i + g.Bytes.Length - 1] g.Bytes)
        cursor <- idx + g.Bytes.Length
        yield g.Name, rodataAddr + int64 idx ]
    |> dict

// ================================================================ 2. THE OBLIGATIONS

type Obligation =
    { Id: string
      Kind: string
      Logic: string        // QF_LIA | QF_BV
      Statement: string    // human-readable, for the ledger and the slide
      Source: string       // where it was born (file:line:col, or the compiler stage)
      Refs: string list    // external rule cross-references (CWE ids)
      Smt: string list     // SMT-LIB body: declarations + definition + negated anchor
      Mlir: string list }  // the same formula as `smt` dialect ops (region body)

let describe (g: Global) =
    match contentOf g with
    | "" -> "the empty string"
    | c -> sprintf "\"%s\"" (c.Replace("\n", "\\n").Replace("\r", "\\r"))

// build-time provenance: the obligation's position in the lowered IR
let mlirAt (line: int) (detail: string) = sprintf "07_output.mlir:%d (%s)" line detail

let slug (g: Global) =
    match contentOf g with
    | "" -> "empty"
    | "\n" -> "newline"
    | ", " -> "comma_space"
    | "!" -> "bang"
    | c ->
        let words = Regex.Matches(c.ToLowerInvariant(), "[a-z0-9]+") |> Seq.map (fun m -> m.Value) |> Seq.truncate 3
        if Seq.isEmpty words then g.Name else String.Join("_", words)

// slugs are display names, not identities: uniquify so distinct globals with
// colliding slugs ("hello world" vs "Hello, World") never share an anchor name
let slugOf =
    let seen = System.Collections.Generic.Dictionary<string, int>()
    let m = System.Collections.Generic.Dictionary<string, string>()
    for g in globals |> List.sortBy (fun g -> g.Order) do
        let s = slug g
        let n = match seen.TryGetValue s with | true, c -> c + 1 | _ -> 1
        seen[s] <- n
        m[g.Name] <- if n = 1 then s else sprintf "%s_%d" s n
    m

// readln input-bound facts: buffer alloc size and read() length (with their
// IR lines), from @Console.readln
let readlnFacts =
    let m = Regex.Match(mlirText, "func\\.func @Console\\.readln.*?\\n}", RegexOptions.Singleline)
    if not m.Success then None else
    let body = m.Value
    let consts =
        Regex.Matches(body, "%(\\w+) = arith\\.constant (\\d+) : (?:index|i64)")
        |> Seq.map (fun c -> c.Groups[1].Value, int c.Groups[2].Value) |> dict
    let allocSize =
        Regex.Matches(body, "memref\\.alloc\\((%?\\w+)\\)")
        |> Seq.tryPick (fun a ->
            let v = a.Groups[1].Value.TrimStart('%')
            match consts.TryGetValue v with true, n -> Some n | _ -> None)
    let readCall = Regex.Match(body, "func\\.call @read\\(%\\w+, %\\w+, %(\\w+)\\)")
    let readLen =
        if readCall.Success then (match consts.TryGetValue readCall.Groups[1].Value with true, n -> Some n | _ -> None) else None
    let readLine = if readCall.Success then lineOfIndex (m.Index + readCall.Index) else 0
    let copyLine =
        let sub = Regex.Match(body, "arith\\.subi")
        if sub.Success then lineOfIndex (m.Index + sub.Index) else readLine
    match allocSize, readLen with
    | Some b, Some l -> Some (b, l, readLine, copyLine)
    | _ -> None

let obligations =
    [ for g in globals do
        let name, L, S = slugOf[g.Name], g.Bytes.Length - 1, g.Storage
        // -- storage reservation: allocated cell is exactly logical length + NUL
        yield { Id = sprintf "storage_%s" name
                Kind = "storage-reservation"; Logic = "QF_LIA"
                Statement = sprintf "storage for %s is exactly its logical length %d plus one terminator byte (%d = %d + 1)" (describe g) L S L
                Source = mlirAt g.Line (sprintf "@%s" g.Name)
                Refs = ["CWE-131"]
                Smt = [ sprintf "(assert (= storage_%s (= %d (+ %d 1))))" name S L
                        sprintf "(assert (not storage_%s))" name ]
                Mlir = [ sprintf "%%s = smt.int.constant %d" S
                         sprintf "%%l = smt.int.constant %d" L
                         "%one = smt.int.constant 1"
                         "%sum = smt.int.add %l, %one"
                         "%def = smt.eq %s, %sum : !smt.int"
                         sprintf "%%ob = smt.declare_fun \"storage_%s\" : !smt.bool" name
                         "%bind = smt.eq %ob, %def : !smt.bool"
                         "smt.assert %bind"
                         "%neg = smt.not %ob"
                         "smt.assert %neg" ] }
        // -- view discipline: the written view is the logical string, strictly inside storage
        match views.TryGetValue g.Name with
        | false, _ -> ()
        | true, (viewSize, castLine) ->
          yield { Id = sprintf "view_%s" name
                  Kind = "view-containment"; Logic = "QF_LIA"
                  Statement = sprintf "the view handed to write() for %s is exactly %d bytes and strictly inside its %d-byte storage (the terminator is never written)" (describe g) viewSize S
                  Source = mlirAt castLine "reinterpret_cast"
                  Refs = ["CWE-787"]
                  Smt = [ sprintf "(assert (= view_%s (and (= %d %d) (< %d %d))))" name viewSize L viewSize S
                          sprintf "(assert (not view_%s))" name ]
                  Mlir = [ sprintf "%%v = smt.int.constant %d" viewSize
                           sprintf "%%l = smt.int.constant %d" L
                           sprintf "%%s = smt.int.constant %d" S
                           "%eq = smt.eq %v, %l : !smt.int"
                           "%lt = smt.int.cmp lt %v, %s"
                           "%def = smt.and %eq, %lt"
                           sprintf "%%ob = smt.declare_fun \"view_%s\" : !smt.bool" name
                           "%bind = smt.eq %ob, %def : !smt.bool"
                           "smt.assert %bind"
                           "%neg = smt.not %ob"
                           "smt.assert %neg" ] }
        // -- NUL sentinel, in the bitvector fragment
        let last = g.Bytes[g.Bytes.Length - 1]
        yield { Id = sprintf "sentinel_%s" name
                Kind = "terminator-sentinel"; Logic = "QF_BV"
                Statement = sprintf "the final storage byte of %s is the 0x00 terminator (byte value 0x%02x)" (describe g) last
                Source = mlirAt g.Line (sprintf "@%s" g.Name)
                Refs = ["CWE-170"]
                Smt = [ sprintf "(assert (= sentinel_%s (= #x%02x #x00)))" name last
                        sprintf "(assert (not sentinel_%s))" name ]
                Mlir = [ sprintf "%%b = smt.bv.constant #smt.bv<%d> : !smt.bv<8>" last
                         "%z = smt.bv.constant #smt.bv<0> : !smt.bv<8>"
                         "%def = smt.eq %b, %z : !smt.bv<8>"
                         sprintf "%%ob = smt.declare_fun \"sentinel_%s\" : !smt.bool" name
                         "%bind = smt.eq %ob, %def : !smt.bool"
                         "smt.assert %bind"
                         "%neg = smt.not %ob"
                         "smt.assert %neg" ] }
      // -- the memory map: consecutive emission => pairwise disjoint, exact span
      let ordered = globals |> List.sortBy (fun g -> g.Order)
      let sizes = ordered |> List.map (fun g -> g.Storage)
      let span = List.sum sizes
      let names = ordered |> List.map slug
      let bases = names |> List.map (sprintf "b_%s")
      let adjacency =
          [ for i in 1 .. bases.Length - 1 ->
              sprintf "(assert (= %s (+ %s %d)))" bases[i] bases[i-1] sizes[i-1] ]
      let disjoint =
          [ for i in 0 .. bases.Length - 1 do
              for j in i + 1 .. bases.Length - 1 ->
                sprintf "(or (<= (+ %s %d) %s) (<= (+ %s %d) %s))" bases[i] sizes[i] bases[j] bases[j] sizes[j] bases[i] ]
      let mlirAdj =
          [ for i in 1 .. bases.Length - 1 do
              yield sprintf "%%c%d = smt.int.constant %d" i sizes[i-1]
              yield sprintf "%%a%d = smt.int.add %%%s, %%c%d" i bases[i-1] i
              yield sprintf "%%adj%d = smt.eq %%%s, %%a%d : !smt.int" i bases[i] i
              yield sprintf "smt.assert %%adj%d" i ]
      let mlirDisj =
          [ for i in 0 .. bases.Length - 1 do
              for j in i + 1 .. bases.Length - 1 do
                yield sprintf "%%si%d%d = smt.int.constant %d" i j sizes[i]
                yield sprintf "%%ei%d%d = smt.int.add %%%s, %%si%d%d" i j bases[i] i j
                yield sprintf "%%li%d%d = smt.int.cmp le %%ei%d%d, %%%s" i j i j bases[j]
                yield sprintf "%%sj%d%d = smt.int.constant %d" i j sizes[j]
                yield sprintf "%%ej%d%d = smt.int.add %%%s, %%sj%d%d" i j bases[j] i j
                yield sprintf "%%lj%d%d = smt.int.cmp le %%ej%d%d, %%%s" i j i j bases[i]
                yield sprintf "%%d%d%d = smt.or %%li%d%d, %%lj%d%d" i j i j i j ]
      let disjVars = [ for i in 0 .. bases.Length - 1 do for j in i + 1 .. bases.Length - 1 -> sprintf "%%d%d%d" i j ]
      yield { Id = "rodata_map"
              Kind = "memory-map-disjointness"; Logic = "QF_LIA"
              Statement = sprintf "the %d emitted string globals, laid out consecutively, occupy pairwise-disjoint ranges spanning exactly %d bytes" globals.Length span
              Source = sprintf "07_output.mlir lines %s" (globals |> List.sortBy (fun g -> g.Order) |> List.map (fun g -> string g.Line) |> String.concat ",")
              Refs = ["CWE-787"; "CWE-125"]
              Smt = [ for b in bases -> sprintf "(declare-const %s Int)" b ]
                    @ [ sprintf "(assert (>= %s 0))" bases[0] ]
                    @ adjacency
                    @ [ sprintf "(assert (= rodata_map (and %s (= (+ %s %d) (+ %s %d)))))"
                          (String.Join(" ", disjoint)) bases[bases.Length-1] sizes[sizes.Length-1] bases[0] span
                        "(assert (not rodata_map))" ]
              Mlir = [ for b in bases -> sprintf "%%%s = smt.declare_fun \"%s\" : !smt.int" b b ]
                     @ [ "%zero = smt.int.constant 0"
                         sprintf "%%nn = smt.int.cmp ge %%%s, %%zero" bases[0]
                         "smt.assert %nn" ]
                     @ mlirAdj @ mlirDisj
                     @ [ sprintf "%%alldisj = smt.and %s" (String.Join(", ", disjVars))
                         sprintf "%%lastsz = smt.int.constant %d" sizes[sizes.Length-1]
                         sprintf "%%hi = smt.int.add %%%s, %%lastsz" bases[bases.Length-1]
                         sprintf "%%spanc = smt.int.constant %d" span
                         sprintf "%%lo = smt.int.add %%%s, %%spanc" bases[0]
                         "%spaneq = smt.eq %hi, %lo : !smt.int"
                         "%def = smt.and %alldisj, %spaneq"
                         "%ob = smt.declare_fun \"rodata_map\" : !smt.bool"
                         "%bind = smt.eq %ob, %def : !smt.bool"
                         "smt.assert %bind"
                         "%neg = smt.not %ob"
                         "smt.assert %neg" ] }
      // -- interactive input soundness: read() is bounded by its buffer,
      //    and the right-sized copy stays in bounds for ANY successful read
      match readlnFacts with
      | None -> ()
      | Some (bufSize, readLen, readLine, copyLine) ->
        yield { Id = "read_bound"
                Kind = "input-buffer-bound"; Logic = "QF_LIA"
                Statement = sprintf "the read() syscall is limited to %d bytes into a buffer allocated with exactly %d bytes: the kernel can never write past the buffer" readLen bufSize
                Source = mlirAt readLine "readln @read call"
                Refs = ["CWE-120"]
                Smt = [ sprintf "(assert (= read_bound (<= %d %d)))" readLen bufSize
                        "(assert (not read_bound))" ]
                Mlir = [ sprintf "%%l = smt.int.constant %d" readLen
                         sprintf "%%b = smt.int.constant %d" bufSize
                         "%le = smt.int.cmp le %l, %b"
                         "%ob = smt.declare_fun \"read_bound\" : !smt.bool"
                         "%bind = smt.eq %ob, %le : !smt.bool"
                         "smt.assert %bind"
                         "%neg = smt.not %ob"
                         "smt.assert %neg" ] }
        yield { Id = "read_copy_bound"
                Kind = "input-copy-bound"; Logic = "QF_LIA"
                Statement = sprintf "for ANY successful read of r bytes (1 <= r <= %d), the trimmed copy allocates r-1 bytes, which stays within the %d-byte input bound: a symbolic theorem over all runs, not a constant check" readLen readLen
                Source = mlirAt copyLine "readln copy size"
                Refs = ["CWE-120"; "CWE-787"]
                Smt = [ "(declare-const r Int)"
                        "(assert (>= r 1))"
                        sprintf "(assert (<= r %d))" readLen
                        sprintf "(assert (= read_copy_bound (<= (- r 1) %d)))" (readLen - 1)
                        "(assert (not read_copy_bound))" ]
                Mlir = [ "%r = smt.declare_fun \"r\" : !smt.int"
                         "%one = smt.int.constant 1"
                         "%ge = smt.int.cmp ge %r, %one"
                         "smt.assert %ge"
                         sprintf "%%max = smt.int.constant %d" readLen
                         "%le = smt.int.cmp le %r, %max"
                         "smt.assert %le"
                         "%trim = smt.int.sub %r, %one"
                         sprintf "%%cap = smt.int.constant %d" (readLen - 1)
                         "%inb = smt.int.cmp le %trim, %cap"
                         "%ob = smt.declare_fun \"read_copy_bound\" : !smt.bool"
                         "%bind = smt.eq %ob, %inb : !smt.bool"
                         "smt.assert %bind"
                         "%neg = smt.not %ob"
                         "smt.assert %neg" ] } ]

// ================================================================ 3. LEDGER

let ledger =
    let opts = JsonSerializerOptions(WriteIndented = true)
    let elf =
        {| rodata = {| address = sprintf "0x%x" rodataAddr; size = rodataSize |}
           runtimeContribution =
             match glibcStamp with
             | Some (a, s) -> box {| symbol = "_IO_stdin_used"; owner = "glibc crt1.o"; address = sprintf "0x%x" a; size = s |}
             | None -> box null
           moduleGlobals =
             [ for g in globals |> List.sortBy (fun g -> g.Order) ->
                 {| name = g.Name; content = contentOf g; storage = g.Storage
                    address = sprintf "0x%x" elfPlacement[g.Name] |} ] |}
    let doc =
        {| generated = "HelloProof Prover.fsx"
           sample = "sample/HelloWorld.fs"
           obligations =
             [ for ob in obligations ->
                 {| id = ob.Id; kind = ob.Kind; logic = ob.Logic
                    statement = ob.Statement; source = ob.Source
                    refs = ob.Refs |} ]
           elfModel = elf |}
    let json = JsonSerializer.Serialize(doc, opts)
    File.WriteAllText(Path.Combine(outDir, "ledger.json"), json)
    doc

// ================================================================ 4. DESIGN-TIME LEG: SMT-LIB → cvc5

let smtFile = Path.Combine(outDir, "obligations.smt2")
let smtText =
    obligations
    |> List.map (fun ob ->
        String.Join("\n",
            [ sprintf "; %s: %s" ob.Id ob.Statement
              sprintf "; born at: %s" ob.Source
              sprintf "(set-logic %s)" ob.Logic
              sprintf "(declare-const %s Bool)" ob.Id ]
            @ ob.Smt
            @ [ "(check-sat)"; "(reset)" ]))
    |> String.concat "\n\n"
File.WriteAllText(smtFile, smtText + "\n")

let designVerdicts =
    let out = must "cvc5" smtFile
    out.Split('\n') |> Array.filter (fun l -> l = "sat" || l = "unsat" || l = "unknown")

// ================================================================ 5. BUILD-TIME LEG: smt dialect MLIR → export → cvc5

let mlirFile = Path.Combine(outDir, "obligations.mlir")
let mlirModule =
    let scope (ob: Obligation) =
        String.Join("\n",
            [ sprintf "// %s: %s" ob.Id ob.Statement
              sprintf "// born at: %s" ob.Source
              "smt.solver () : () -> () {"
              sprintf "  smt.set_logic \"%s\"" ob.Logic ]
            @ (ob.Mlir |> List.map (sprintf "  %s"))
            @ [ "  smt.check sat {} unknown {} unsat {}"
                "}" ])
    obligations |> List.map scope |> String.concat "\n\n"
File.WriteAllText(mlirFile, mlirModule + "\n")

// verify the dialect module parses, then export to SMT-LIB
must "mlir-opt" (sprintf "%s -o /dev/null" mlirFile) |> ignore
let exported = must "mlir-translate" (sprintf "--export-smtlib %s" mlirFile)
File.WriteAllText(Path.Combine(outDir, "exported.smt2"), exported)

let buildVerdicts =
    let out = must "cvc5" (Path.Combine(outDir, "exported.smt2"))
    out.Split('\n') |> Array.filter (fun l -> l = "sat" || l = "unsat" || l = "unknown")

// ================================================================ 6. CERTIFICATES: per-obligation Alethe proofs

let certResults =
    [ for ob in obligations ->
        let f = Path.Combine(harnessCertDir, ob.Id + ".smt2")
        File.WriteAllText(f,
            String.Join("\n",
                [ sprintf "(set-logic %s)" ob.Logic
                  sprintf "(declare-const %s Bool)" ob.Id ]
                @ ob.Smt @ [ "(check-sat)" ]) + "\n")
        let code, out, _err = run "cvc5" (sprintf "--dump-proofs --proof-format-mode=alethe --proof-granularity=dsl-rewrite %s" f)
        if code = 0 && out.StartsWith "unsat" then
            File.WriteAllText(Path.Combine(harnessCertDir, ob.Id + ".alethe"), out)
            ob.Id, "alethe"
        else
            // fall back to cvc5's native proof format if Alethe doesn't cover the logic
            let code2, out2, _ = run "cvc5" (sprintf "--dump-proofs %s" f)
            if code2 = 0 && out2.StartsWith "unsat" then
                File.WriteAllText(Path.Combine(harnessCertDir, ob.Id + ".proof"), out2)
                ob.Id, "native"
            else ob.Id, "FAILED" ]

// ================================================================ 7. DESIGN-TIME OBLIGATIONS (PSG)
// The ProofObligations nanopass in Composer births these; SMTTransfer emits the
// build-time form. The harness only DISPATCHES: nothing here is synthesized.

type CompilerOb = { Id: string; Statement: string; Source: string; Logic: string; Refs: string list }

let compilerLedgerPath = Path.Combine(interDir, "06a_obligations.json")
let compilerSmtPath = Path.Combine(interDir, "06b_obligations.smt2")
let compilerMlirPath = Path.Combine(interDir, "09_obligations.mlir")

let compilerObs =
    if not (File.Exists compilerLedgerPath) then [] else
    let doc = JsonDocument.Parse(File.ReadAllText compilerLedgerPath)
    [ for ob in doc.RootElement.GetProperty("obligations").EnumerateArray() ->
        { Id = ob.GetProperty("id").GetString()
          Statement = ob.GetProperty("statement").GetString()
          Source = ob.GetProperty("source").GetString()
          Logic = ob.GetProperty("logic").GetString()
          Refs =
            match ob.TryGetProperty("refs") with
            | true, r -> [ for x in r.EnumerateArray() -> x.GetString() ]
            | _ -> [] } ]

let compilerDesignVerdicts =
    if compilerObs.IsEmpty then [||] else
    (must "cvc5" compilerSmtPath).Split('\n')
    |> Array.filter (fun l -> l = "sat" || l = "unsat" || l = "unknown")

let compilerBuildVerdicts, anchorsPreserved =
    if compilerObs.IsEmpty then [||], false else
    must "mlir-opt" (sprintf "%s -o /dev/null" compilerMlirPath) |> ignore
    let exported = must "mlir-translate" (sprintf "--export-smtlib %s" compilerMlirPath)
    File.WriteAllText(Path.Combine(outDir, "exported_compiler.smt2"), exported)
    // ledger-driven identity: every anchor named in 06a must appear verbatim
    // (word-bounded, so storage_hello never matches inside storage_hello_2)
    // in BOTH the design-time SMT-LIB and the exported build-time form
    let appearsIn (text: string) (id: string) =
        Regex.IsMatch(text, sprintf "\\b%s\\b" (Regex.Escape id))
    let designText = File.ReadAllText compilerSmtPath
    let verdicts =
        (must "cvc5" (Path.Combine(outDir, "exported_compiler.smt2"))).Split('\n')
        |> Array.filter (fun l -> l = "sat" || l = "unsat" || l = "unknown")
    verdicts, (compilerObs |> List.forall (fun ob -> appearsIn designText ob.Id && appearsIn exported ob.Id))

// per-obligation Alethe certificates for the compiler-born set (split 06b scopes)
let compilerCerts =
    if compilerObs.IsEmpty then [] else
    File.ReadAllText(compilerSmtPath).Split("\n\n")
    |> Array.toList
    |> List.choose (fun scopeText ->
        // each scope's header comment is "; <id>: <statement>"
        let idm = Regex.Match(scopeText, "; ([a-z0-9_]+):")
        if not idm.Success then None else
        let id = idm.Groups[1].Value
        let f = Path.Combine(compilerCertDir, id + ".smt2")
        File.WriteAllText(f, scopeText.Replace("(reset)", "") + "\n")
        let code, out, _ = run "cvc5" (sprintf "--dump-proofs --proof-format-mode=alethe --proof-granularity=dsl-rewrite %s" f)
        if code = 0 && out.StartsWith "unsat" then
            File.WriteAllText(Path.Combine(compilerCertDir, id + ".alethe"), out)
            Some (id, "alethe")
        else Some (id, "FAILED"))

// ================================================================ 8. ROCQ CODA
// The binary's ACTUAL memory map, extracted from the ELF and stated as Rocq
// definitions; the obligations reproved against those concrete addresses by
// lia/reflexivity. Independent re-verification: the form a certification lab
// would run with its own tools.

let rocqDir = Path.Combine(outDir, "rocq")
Directory.CreateDirectory(rocqDir) |> ignore

let rocqFile = Path.Combine(rocqDir, "MemoryMap.v")
let rocqText =
    let sb = StringBuilder()
    let line (s: string) = sb.AppendLine(s) |> ignore
    let ordered = globals |> List.sortBy (fun g -> g.Order)

    // every extent in .rodata, sorted by address: the glibc stamp, the module's
    // globals, and the alignment paddings between them (gated zero-filled below)
    let namedExtents =
        ((match glibcStamp with Some (a, s) -> [("glibc_stamp", a, s, None)] | None -> [])
         @ (ordered |> List.map (fun g -> (slugOf[g.Name], elfPlacement[g.Name], g.Storage, Some g.Bytes))))
        |> List.sortBy (fun (_, a, _, _) -> a)
    let paddingRegions =
        let mutable cursor = rodataAddr
        [ for (_, addr, size, _) in namedExtents do
            if addr > cursor then yield (cursor, int (addr - cursor))
            cursor <- max cursor (addr + int64 size)
          if cursor < rodataAddr + int64 rodataSize then
            yield (cursor, int (rodataAddr + int64 rodataSize - cursor)) ]
    // harness gate: padding bytes must be zero in the actual ELF, or we refuse to emit
    let paddingBytes =
        [ for (addr, size) in paddingRegions ->
            let bytes = [| for i in 0 .. size - 1 -> rodataBytes[int (addr - rodataAddr) + i] |]
            if bytes |> Array.exists ((<>) 0) then
                failwithf "padding at 0x%x is not zero-filled: rodata accounting is wrong" addr
            (addr, size, bytes) ]
    let allExtents =
        (namedExtents
         @ (paddingBytes |> List.mapi (fun i (a, s, b) -> (sprintf "padding_%d" i, a, s, Some b))))
        |> List.sortBy (fun (_, a, _, _) -> a)
    let extName (n, _, _, _) = n
    let unfoldAll =
        "rodata_addr, rodata_size, "
        + String.Join(", ", allExtents |> List.collect (fun e -> [extName e + "_addr"; extName e + "_size"]))

    line "(* HelloProof: the compiled binary's memory map, extracted from the ELF,"
    line "   with the compiler's proof obligations reproved against it in Rocq."
    line "   Generated by Prover.fsx from readelf/objdump of targets/helloworld. *)"
    line ""
    line "From Stdlib Require Import ZArith Lia List."
    line "Import ListNotations."
    line "Open Scope Z_scope."
    line ""
    line "(* ── the ELF model: the section and every extent inside it ────────── *)"
    line (sprintf "Definition rodata_addr : Z := %d." rodataAddr)
    line (sprintf "Definition rodata_size : Z := %d." rodataSize)
    for (n, a, s, bytesOpt) in allExtents do
        line (sprintf "Definition %s_addr : Z := %d." n a)
        line (sprintf "Definition %s_size : Z := %d." n s)
        match bytesOpt with
        | Some bytes -> line (sprintf "Definition %s_bytes : list Z := [%s]." n (String.Join("; ", bytes)))
        | None -> ()
    line ""
    line "(* ── storage discipline, re-proved (compiler obligations) ─────────── *)"
    for g in ordered do
        let n = slugOf[g.Name]
        let L = g.Bytes.Length - 1
        line (sprintf "Lemma storage_%s : %s_size = %d + 1." n n L)
        line "Proof. reflexivity. Qed."
        line (sprintf "Lemma sentinel_%s : nth %d %s_bytes 1 = 0." n L n)
        line "Proof. reflexivity. Qed."
    line ""
    line "(* ── the paddings are genuinely zero-filled (bytes from the ELF) ──── *)"
    for i in 0 .. paddingBytes.Length - 1 do
        line (sprintf "Lemma padding_%d_zero : forallb (Z.eqb 0) padding_%d_bytes = true." i i)
        line "Proof. reflexivity. Qed."
    line ""
    line "(* ── every byte of .rodata accounted for ──────────────────────────── *)"
    line (sprintf "Lemma rodata_fully_accounted : %s = rodata_size."
            (String.Join(" + ", allExtents |> List.map (fun e -> extName e + "_size"))))
    line "Proof. reflexivity. Qed."
    line ""
    line "(* extents in address order tile the section exactly: the first starts"
    line "   at the base, each begins where the previous ends, the last ends at"
    line "   the section limit: 'every byte accounted' as a theorem, not a sum *)"
    line "Lemma rodata_tiled :"
    let tilingParts =
        [ sprintf "  %s_addr = rodata_addr" (extName allExtents[0]) ]
        @ [ for i in 1 .. allExtents.Length - 1 ->
              let p = extName allExtents[i-1]
              let c = extName allExtents[i]
              sprintf "  %s_addr = %s_addr + %s_size" c p p ]
        @ [ let l = extName allExtents[allExtents.Length - 1]
            sprintf "  %s_addr + %s_size = rodata_addr + rodata_size" l l ]
    line (String.Join(" /\\\n", tilingParts) + ".")
    line (sprintf "Proof. unfold %s; lia. Qed." unfoldAll)
    line ""
    line "Lemma extents_pairwise_disjoint :"
    let disjParts =
        [ for i in 0 .. allExtents.Length - 1 do
            for j in i + 1 .. allExtents.Length - 1 ->
              let a = extName allExtents[i]
              let b = extName allExtents[j]
              sprintf "  (%s_addr + %s_size <= %s_addr \\/ %s_addr + %s_size <= %s_addr)" a a b b b a ]
    line (String.Join(" /\\\n", disjParts) + ".")
    line (sprintf "Proof. unfold %s; lia. Qed." unfoldAll)
    line ""
    line "Lemma extents_within_section :"
    let inParts =
        allExtents |> List.map (fun e ->
            let n = extName e
            sprintf "  (rodata_addr <= %s_addr /\\ %s_addr + %s_size <= rodata_addr + rodata_size)" n n n)
    line (String.Join(" /\\\n", inParts) + ".")
    line (sprintf "Proof. unfold %s; lia. Qed." unfoldAll)
    line ""
    line "(* ── the symbolic obligation, universally quantified ──────────────── *)"
    match readlnFacts with
    | Some (bufSize, readLen, _, _) ->
        line (sprintf "Lemma read_copy_bound : forall r : Z, 1 <= r <= %d -> r - 1 <= %d." readLen (readLen - 1))
        line "Proof. intros; lia. Qed."
        line (sprintf "Lemma read_bound : %d <= %d." readLen bufSize)
        line "Proof. lia. Qed."
    | None -> ()
    sb.ToString()
File.WriteAllText(rocqFile, rocqText)

let rocqStatus =
    let checker =
        [ "rocq", "compile"; "coqc", "" ]
        |> List.tryPick (fun (exe, sub) ->
            let code, _, _ = run "sh" (sprintf "-c \"command -v %s\"" exe)
            if code = 0 then Some (exe, sub) else None)
    match checker with
    | Some (exe, sub) ->
        let args = if sub = "" then rocqFile else sprintf "%s %s" sub rocqFile
        let code, _, err = run exe args
        if code = 0 then "CHECKED"
        else
            // surface the actual Error: line, not just the file/position header
            let salient =
                err.Split('\n')
                |> Array.filter (fun l -> l.Trim() <> "")
                |> Array.truncate 3
                |> String.concat " | "
            sprintf "FAILED: %s" salient
    | None -> "generated (no rocq/coqc installed yet)"

// ================================================================ 9. SUMMARY

// ── Thuja ANSI bridge: same pattern as Composer's CLI/Output.fs: Thuja's
// Color vocabulary bridged to SGR escapes, so the palette carries forward
// to a TUI mode. NO_COLOR (https://no-color.org/) disables.
let useColor = Environment.GetEnvironmentVariable "NO_COLOR" |> isNull
let fg (color: Color) =
    match color with
    | Reset -> "\x1b[0m"
    | Ansi code -> sprintf "\x1b[38;5;%dm" code
    | Rgb (r, g, b) -> sprintf "\x1b[38;2;%d;%d;%dm" r g b
let rst = "\x1b[0m"
let c (color: Color) (text: string) = if useColor then fg color + text + rst else text
let dim (text: string) = if useColor then "\x1b[2m" + text + rst else text
let bold (text: string) = if useColor then "\x1b[1m" + text + rst else text
let banner (s: string) = bold (c Color.Cyan s)
let white s = c (Ansi 15uy) s
let orange s = c (Ansi 208uy) s

let pad (n: int) (s: string) = s.PadRight(n)
let shorten (s: string) n = if String.length s > n then s[.. n - 3] + "..." else s
let rel (s: string) = if s.StartsWith root then Path.GetRelativePath(root, s) else s
let mark v = if v = "unsat" then c Color.Green (pad 11 "unsat ✓") else c Color.Red (pad 11 (v + " ✗"))
let markCert cert = if cert = "FAILED" then c Color.Red cert else dim cert
let cwe (refs: string list) =
    match refs with
    | [] -> pad 12 ""
    | first :: rest ->
        let tail = rest |> List.map (fun r -> r.Replace("CWE-", ""))
        pad 12 (String.Join("/", first :: tail))

printfn ""
printfn "%s" (banner (sprintf "══ DESIGN-TIME OBLIGATIONS — Program Semantic Graph (PSG) (%d) ══" compilerObs.Length))
printfn "%s %s %s %s %s" (bold (pad 28 "obligation")) (bold (pad 40 "born at")) (bold (pad 12 "CWE")) (bold (pad 11 "PSG")) (bold "cert")
printfn "%s" (dim (String.replicate 100 "─"))
for i, ob in List.indexed compilerObs do
    let d = if i < compilerDesignVerdicts.Length then compilerDesignVerdicts[i] else "?"
    let cert = compilerCerts |> List.tryFind (fun (id, _) -> id = ob.Id) |> Option.map snd |> Option.defaultValue "?"
    printfn "%s %s %s %s %s" (pad 28 (shorten ob.Id 28)) (dim (pad 40 (shorten (rel ob.Source) 40))) (c (Ansi 187uy) (cwe ob.Refs)) (mark d) (markCert cert)
printfn "obligation identity (design-time SMT-LIB ≡ SMT-dialect export): %s"
    (if anchorsPreserved then orange "PRESERVED" else c Color.Red "BROKEN")

printfn ""
printfn "%s" (banner (sprintf "══ BUILD-TIME PROOF — lowering analysis: emitted MLIR + linked ELF (%d) ══" obligations.Length))
printfn "%s %s %s %s %s" (bold (pad 28 "obligation")) (bold (pad 40 "born at")) (bold (pad 12 "CWE")) (bold (pad 11 "MLIR")) (bold "cert")
printfn "%s" (dim (String.replicate 100 "─"))
for i, ob in List.indexed obligations do
    let b = if i < buildVerdicts.Length then buildVerdicts[i] else "?"
    let cert = certResults |> List.find (fun (id, _) -> id = ob.Id) |> snd
    printfn "%s %s %s %s %s" (pad 28 (shorten ob.Id 28)) (dim (pad 40 (shorten ob.Source 40))) (c (Ansi 187uy) (cwe ob.Refs)) (mark b) (markCert cert)

printfn ""
printfn "%s" (banner "══ ROCQ CODA — obligations reproved in the ELF binary ══")
printfn "targets/rocq/MemoryMap.v: %s"
    (if rocqStatus = "CHECKED" then c Color.Green "CHECKED"
     elif rocqStatus.StartsWith "FAILED" then c Color.Red rocqStatus
     else c Color.Yellow rocqStatus)
printfn ""
// the legend lights up: green verdict word, white prose, orange conclusion
printfn "%s %s %s"
    (c Color.Green "unsat")
    (white "= the negated obligation is unsatisfiable = the obligation")
    (orange "HOLDS")
// one pastel per artifact: mint, light cyan, beige, light yellow, lavender, smoke
printfn "%s %s  %s  %s  %s  %s  %s"
    (white "artifacts:")
    (c (Ansi 121uy) "sample/targets/intermediates/{06a,06b,09}*")
    (c (Ansi 159uy) "targets/ledger.json")
    (c (Ansi 187uy) "targets/*.smt2")
    (c (Ansi 229uy) "targets/*.mlir")
    (c (Ansi 183uy) "targets/certs/")
    (c (Ansi 252uy) "targets/rocq/")

let allHold =
    Array.forall ((=) "unsat") designVerdicts && designVerdicts.Length = obligations.Length
    && Array.forall ((=) "unsat") buildVerdicts && buildVerdicts.Length = obligations.Length
    && Array.forall ((=) "unsat") compilerDesignVerdicts && compilerDesignVerdicts.Length = compilerObs.Length
    && Array.forall ((=) "unsat") compilerBuildVerdicts && compilerBuildVerdicts.Length = compilerObs.Length
    && anchorsPreserved
    && certResults |> List.forall (fun (_, s) -> s <> "FAILED")
    && compilerCerts.Length = compilerObs.Length
    && compilerCerts |> List.forall (fun (_, s) -> s <> "FAILED")
    && not (rocqStatus.StartsWith "FAILED")
exit (if allHold then 0 else 1)
