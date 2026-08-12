# Demo runbook

**The governing rule: nothing compiles on site.** Every binary and bitstream is built,
verified and captured before you travel. This document exists because the toolchain has
evaporated three times, and each reconstruction costs 20–40 minutes, which you do not
have at 09:34 on a Main Stage.

---

## Part 1: The toolchain pin (the biggest single risk)

HelloWayland **cannot** be built by Composer HEAD, nor by the installed `composer`
dotnet tool. It needs a specific historical combination, because the framework repos it
depends on are frozen at March-era state while the MLIR plugins must match the *system*
LLVM.

### The working pin

| repo | commit | note |
| --- | --- | --- |
| Composer | `1bea3f7` | "solidify memref FFI marshaling", Mar 10 |
| clef | `fddc7bd5f` | needs two patches, below |
| Thuja | `e1b855d` | |
| Fidelity.Data | `89b3a4b` | rename `.clef` → `.fs` **and** rewrite `.fsproj` `Include=` paths |

Lay them out as siblings, then `dotnet build` in `Composer/src` (dotnet 10 via mise).

> **The Fidelity.Data trap.** Renaming the sources is not enough. Both
> `Fidelity.Data.fsproj` and `Fidelity.Data.Tests.fsproj` carry `Include="....clef"`
> attributes, and FSC stops with `FS0226` if you miss them. This cost a full build cycle
> once already.

### The two clef patches

Both are verbatim backports of code that exists in clef main:

1. `src/Compiler/NativeTypedTree/Expressions/Types.fs`: add to
   `tryResolveBuiltinTypeConstructor`:
   ```fsharp
   | "array", [elem] -> Some (NativeType.TApp(NativeTypes.Types.arrayTyCon, [elem]))
   ```
   Without it, `int array` is not denotable in a signature and `Trace.fillTable` will
   not typecheck.

2. `Project/FidprojLoader.fs` + `Project/ProjectChecker.fs`: fall back to the project's
   own `[platform]` section when there is no platform dependency. Only needed for the
   standalone kernel fidproj. Without it you get the misleading *"No platform context
   available from CCS"*.

### The MLIR plugins

The committed March `.so` files no longer load against current system LLVM. Rebuild from
`~/repos/mlir-plugins` (it has a configured `build/`, and `cmake --build build` re-links both
in about a minute), then expose a **flat** directory containing both
`flat-closure-lowering.so` and `reconcile-ffi-externs.so`.

These live under `~/repos`, not the scratchpad, so they usually survive. Check anyway.

### Two toolchains, not one

The pinned build has no `BackEnd/GPU` leg, so:

- **App binaries** (CPU + GPU host) → pinned Composer
- **`.hsaco` kernel** → `~/repos/Composer` (HEAD, which has the leg)

---

## Part 2: Build sequence

```bash
S=<scratch>
COMP=$S/mirror/Composer/src/bin/Debug/net10.0/Composer
export PATH="$HOME/.local/share/mise/installs/dotnet/10.0.101:$PATH"
export DOTNET_ROOT="$HOME/.local/share/mise/installs/dotnet/10.0.101"
export FIDELITY_MLIR_PLUGINS=$S/plugins-flat
export LIBRARY_PATH=/opt/rocm/lib

cd ~/repos/HelloWayland
$COMP compile HelloWayland.fidproj          # → targets/CPU-HelloWayland
$COMP compile HelloWayland.GPU.fidproj      # → targets/GPU-HelloWayland
~/repos/Composer/src/bin/Debug/net10.0/Composer compile HelloWayland.Kernel.fidproj
                                            # → targets/gpu/HelloWaylandKernel.hsaco
```

**Rebuild the kernel whenever `Common/Trace.clef` or the table layout changes.** The two
app binaries and the kernel are compiled by *different compilers* from the same source,
so a signature change can pass one and fail the other.

### Known drift point

`src/Gpu/KernelMain.clef` is a hand-maintained tree-shake anchor. It calls
`Geometry.shadeNormal` etc. directly to keep them alive through tree shaking. When a
`Common` signature changes, **the two hosts compile fine and only the kernel build
catches the arity mismatch.** If the kernel errors with `FS0001: expected 'int', got
'int -> int'`, this is why.

---

## Part 3: Running the demo

```bash
cd ~/repos/HelloWayland
./targets/CPU-HelloWayland      # plate reads: libc / x86-64
./targets/GPU-HelloWayland      # plate reads: ROCm / gfx1151
```

- **Do not set `WAYLAND_DEBUG=1`.** It crashes the app inside libwayland's closure
  logger during `xdg_wm_base_get_xdg_surface`. Latent bridge quirk, not a regression.
- GPU frame rate is **vsync-locked to the panel**: ~179–180 on the laptop, 60 on the 4K.
  If you present through the 4K, the GPU number will read 60 and the contrast collapses.
  **Present from the laptop panel, or say the number out loud rather than showing it.**
- CPU sits at ~5–6 fps at the current glyph size. That is expected and it is the point.

### Window placement

Both windows side by side, same size. Under Hyprland they tile. Verify positions with
`hyprctl -j clients`. Rehearse the exact placement: fumbling window management on stage
is the most avoidable way to lose ninety seconds.

---

## Part 4: The FPGA

- Board: Digilent Arty A7-100T
- Bitstream pre-loaded and **verified on the venue's power** before the room fills
- Capture path: doc-cam or direct feed. Decide once and rehearse the switch
- The cold open is the dry run. If it fails at 0:00, you have 34 minutes to fall back

---

## Part 5: Fallbacks (build these; do not improvise)

| # | asset | covers |
| --- | --- | --- |
| 1 | Screen capture, HelloWayland CPU + GPU side by side, 60 s loop | Wayland/ROCm failure on venue hardware |
| 2 | Video of the Arty board breathing, 30 s loop | board, power, or capture-feed failure |
| 3 | Stills: the eclipse at −30°, 0°, +30° | if motion does not read on the projector |
| 4 | Screenshot of both `.fidproj` files side by side | if live file browsing is too small to read |
| 5 | Screenshot: WrenHello with the inspector console showing the `→ Adjust` / `← CounterChanged` round trip | WebKitGTK, bridge, or window failure at 0:11 |

Capture all four at presentation resolution, on the machine you will present from, and
put them in the slide deck **in position**, not in a folder you would have to find.

> A pre-rendered demo that nobody knows is pre-rendered beats a live demo that fails.
> Rehearse the sentence you say if you switch to it: *"I've got this captured. Let me
> show you what it looks like running."* Say it calmly and move on.

---

## Part 6: Pre-flight checklist (morning of)

- [ ] Both binaries run from a **cold boot**, not a warm shell with env vars set
- [ ] WrenHello runs from a cold boot: counter round-trips, inspector docked, console legible
- [ ] `.hsaco` timestamp is newer than the last `Trace.clef` edit
- [ ] Arty bitstream loaded, board breathing on venue power
- [ ] Capture feed switches cleanly, both directions, three times
- [ ] Fallback assets present *in the deck*, in position
- [ ] Laptop panel is the presentation display (not the 4K): vsync
- [ ] Notifications, screensaver, idle-lock all disabled
- [ ] Terminal font size legible from the back of the room

---

## Part 7: WrenHello (Act I, the shared-edge counter)

A different animal from the other demos: ninety seconds, early, and the job is the claim rather than the spectacle. The governing rule applies unchanged: the binary is built and verified before travel. **Hard cap: 90 seconds.** It is an exhibit you point at, not a demo you explore. If the click sequence cannot be done in ninety rehearsed seconds, present fallback #5 instead.

### Build (only when sources change)

Three stages, strictly in order: Fable/Vite builds the UI, the weld embeds it, Composer compiles the binary.

```bash
cd ~/repos/WrenHello
npm run build                        # fable → vite → weld (dist/index.html → src/Backend/EmbeddedAssets.fs)
composer compile WrenHello.fidproj   # → targets/WrenHello, UI riding in .rodata
```

**The weld is part of the build, not an optimization.** Edit anything under `src/Frontend/` and skip the weld, and the binary serves the stale UI with no error anywhere. `EmbeddedAssets.fs` is generated: never hand-edit it. (WrenHello builds with the installed `composer` tool per its README, unlike HelloWayland's pin. Verify this on a cold rebuild before travel, not the week of.)

### Running

```bash
cd ~/repos/WrenHello && ./targets/WrenHello
```

- Requires the system WebKitGTK (webkit2gtk-4.1). Verify on the presenting machine.
- Open the inspector **before** the talk: right-click → Inspect Element, dock it below, Console tab, font legible from the back row. The round-trip log is half the demo.
- Rehearse the exact click script: **+5, +5, +1**, pause on the console, the weld-and-size sentence, the contract plant, switch back to slides.
- Window placement is rehearsed the same as HelloWayland: fumbling at 0:11 spends the ninety seconds on nothing.

### The honesty line

The splash chip reads "Bridge: Signals → BAREWire → WebSocket", which is the **designed** architecture. What runs today is the WebView script-message channel carrying the same `Shared/Protocol.fs` types. The claims ledger has the sanctioned sentence. Do not improvise a stronger one at 0:11.
