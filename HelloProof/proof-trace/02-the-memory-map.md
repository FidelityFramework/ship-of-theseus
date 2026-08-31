# The Memory Map

A memory map is an account of what sits where in a program's memory: which addresses hold which data, where each region begins and ends, and what owns the space in between. Every running program has one, whether or not anyone writes it down.

On .NET, the CLR builds and maintains that map on your behalf: it decides where objects go, moves them during garbage collection, and never shows you an address unless you go looking with a debugger. Python is more dynamic still: the interpreter creates and discards objects as the script runs, and the layout differs on every execution. In both worlds the map belongs to the runtime, and you never think about it, until there's a problem you can't reach because of that machinery.

A native binary has no runtime tracking anything. Every string in the program is baked in as raw bytes at a fixed position inside the executable file, decided before the program ever runs, and nothing in a normal workflow ever audits that arrangement. The map becomes a fixed object someone could check, and this chapter checks it: where each string sits, that no two overlap, and that every byte in between is accounted for. That is the nature of deterministic memory management.

The per-string obligations of chapter 1 are local facts. The map obligations state how the strings compose into a data section: disjoint ranges, known span, and in the binary, every byte accounted for.

## The Schema, at Design Time

The compiler knows the storages before any address exists. The five reachable strings — the entry unit's four (3, 2, 6, and 18 bytes) and the platform library's newline (2 bytes) — give [`layout_user_strings`](../sample/targets/intermediates/06b_obligations.smt2) five storages to quantify over symbolic base addresses:

```smt2
(declare-const b0 Int)
(declare-const b1 Int)
(declare-const b2 Int)
(declare-const b3 Int)
(declare-const b4 Int)
(assert (>= b0 0))
```

The premises say: lay the storages out consecutively, from any base `b0`. The obligation then asserts pairwise disjointness of all ten range pairs and an exact span of 31 bytes. cvc5 reports `unsat` for the negation: there is no placement satisfying the premises in which any two storages overlap or the span differs from 31. That is a theorem about the layout schema, proven before the linker ran. The artifact-side `rodata_map` states the same schema from the emitted globals — a link-time layout check, artifact-side by nature since addresses exist only after linking, with the concrete addresses audited by the Rocq coda below — and the two now agree on all five storages. (An earlier revision of this compiler proved only the entry unit's four strings at design time, spanning 29 bytes against the artifact's 31: that two-byte gap was the newline leak, and closing it is exactly what the artifact-side excess is for.)

## The Addresses, in the Binary

The linker then placed real bytes. The harness extracted the placement from the ELF with `readelf` and `objdump`, and [`../targets/ledger.json`](../targets/ledger.json) records it:

| extent | address | size |
| --- | --- | --- |
| `_IO_stdin_used` (glibc, crt1.o) | 0x402000 | 4 |
| alignment padding, zero-filled | 0x402004 | 12 |
| `"\n"` | 0x402010 | 2 |
| `", "` | 0x402012 | 3 |
| `"!"` | 0x402015 | 2 |
| `"Hello"` | 0x402017 | 6 |
| alignment padding, zero-filled | 0x40201d | 3 |
| `"Enter your name: "` | 0x402020 | 18 |

The section is `.rodata` at 0x402000, size 50. The sum of the eight extents is 4 + 12 + 2 + 3 + 2 + 6 + 3 + 18 = 50. The harness verifies the padding bytes are zero in the actual section dump before it writes the model, and refuses to proceed otherwise.

## The Theorems Over the Addresses

[`../targets/rocq/MemoryMap.v`](../targets/rocq/MemoryMap.v#L65) states the extracted map as Rocq definitions and proves, among others:

```coq
Lemma rodata_fully_accounted : glibc_stamp_size + padding_0_size + newline_size
  + comma_space_size + bang_size + hello_size + padding_1_size
  + enter_your_name_size = rodata_size.
```

together with `rodata_tiled` (the extents, in address order, cover the section exactly), `extents_pairwise_disjoint` over all 28 pairs, `extents_within_section`, and a `padding_N_zero` lemma per padding whose byte lists come from the section dump.

A reader familiar with formal methods will recognize these as elementary: interval disjointness and coverage over concrete integers, lemmas an undergraduate verification course would assign as exercises. The work of producing them is part of the toolchain. The compiler and harness generate the statements from the artifacts, decision procedures settle the proofs, and by the time a person reviews the result, the conclusion is established. "For free" is the phrase usually attached to this arrangement, and it is imprecise in one respect: the cost is real, and an intelligent compiler pays it on the developer's behalf. The same discharge serves more than one function, and binary certification is among them: the lemmas that check this map are the raw material a certification package would require. Here it's made available as a matter of course. Our goal is to make this as much "part of the furniture" as the type checker performing its duty at the start of building the abstract syntax tree. It should be fast, and it should be reliable.

## Checking This Chapter

```sh
readelf -SW ../sample/targets/helloworld | grep rodata
objdump -s -j .rodata ../sample/targets/helloworld
awk '/; layout_user_strings/,/\(reset\)/' ../sample/targets/intermediates/06b_obligations.smt2 | cvc5 --lang smt2 -
(cd ../targets/rocq && rocq compile MemoryMap.v)
```

The `objdump` output is eleven lines. Reading it against the table above, byte by byte, is the fastest way to convince yourself the model is the binary.
