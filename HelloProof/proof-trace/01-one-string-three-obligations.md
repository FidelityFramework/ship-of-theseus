# One String, Three Obligations

Write `"Hello"` in a program and the finished executable contains those five letters as five bytes. Almost nobody ever looks at them: the compiler put them there, and the compiler is assumed to have gotten it right. This chapter looks at them: one five-byte string, three checkable facts, and the discipline they add up to.

[Line 9](../sample/HelloWorld.clef#L9) of the program partially applies the curried greeter:

```fsharp
let helloGreeter = greet "Hello"              // Partial application
```

The literal `"Hello"` at column 25 is five bytes of UTF-8. The compiler's ProofObligations nanopass observed it in the Program Semantic Graph (PSG) and recorded three obligations, each carrying that source position. Here they are in the ledger, [`../sample/targets/intermediates/06a_obligations.json`](../sample/targets/intermediates/06a_obligations.json):

- `storage_hello`: storage for `"Hello"` is exactly its logical length 5 plus one terminator byte (6 = 5 + 1). CWE-131.
- `view_hello`: the view handed to `write()` is exactly 5 bytes and strictly inside the 6-byte storage (the terminator is never written). CWE-787.
- `sentinel_hello`: the final storage byte is the 0x00 terminator. CWE-170.

## Why a Terminator at All

Clef strings carry their length. The lowered IR passes explicit byte counts to the `write` syscall, so nothing in the language needs a terminator to find the end of a string. The terminator exists for one boundary: C. When a pointer crosses to libc or any other consumer that expects C-string conventions, the buffer is already properly terminated. NUL here is the ASCII byte 0x00, a piece of data-section layout. Clef has no null references, and nothing in this trace is a null check.

## The Facts in the Lowered IR

Each obligation states a fact you can see in the lowered IR. [Line 120](../sample/targets/intermediates/07_output.mlir#L120) is the storage:

```mlir
memref.global "private" constant @str_4116459851 : memref<6xi8> = dense<[72, 101, 108, 108, 111, 0]>
```

Six bytes: the five of `"Hello"` and the terminator. [Line 130](../sample/targets/intermediates/07_output.mlir#L130) is the view taken just before the call into `Console.write`:

```mlir
%v3 = memref.reinterpret_cast %v2 to offset: [0], sizes: [5], strides: [1] : memref<6xi8> to memref<5xi8>
```

A 5-byte window over the 6-byte cell. The syscall receives that window's length, so the terminator stays in memory and out of the output.

## The Composition

Separately, each obligation is a small arithmetic fact. Together they form a statement about discipline:

1. exactly one extra byte is reserved (`storage_hello`),
2. that byte genuinely is 0x00 in the emitted artifact (`sentinel_hello`),
3. the written view stops before it (`view_hello`).

The conjunction says: this string is length-carried inside the language, C-compatible at the boundary, and never written beyond its logical length. The same three-part statement holds for every string in the program, each anchored to the position where you typed it: the interpolation fragments `", "` and `"!"` at 7:33 and 7:41, the prompt at 13:18. The platform's own newline holds the same three facts, but as entries in the exception report: its obligations have no design-time twin today, which marks them as a detected leak rather than part of the record (chapter 5's boundary, chapter 6's ledger).

Three facts about five bytes is deliberately small. It shows the unit of the method: a fact about compiled output, stated precisely enough for a machine to check, settled in microseconds as a yes-or-no question over a handful of integers. The later chapters repeat and compose exactly that unit.

## Checking This Chapter

```sh
cvc5 ../sample/targets/intermediates/06b_obligations.smt2   # 13 x unsat
grep -n "str_4116459851" ../sample/targets/intermediates/07_output.mlir
jq '.obligations[] | select(.id | endswith("_hello"))' ../sample/targets/intermediates/06a_obligations.json
```

The refutation form used throughout: the file asserts each obligation's definition and its negation, and `unsat` means no counterexample exists. Chapter 3 examines that form in detail, and the [primer](00-primer.md) explains why proving by contradiction is the reliable path rather than the suspicious one.
