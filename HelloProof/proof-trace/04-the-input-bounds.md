# The Input Bounds

Many of the most famous attacks in computing history began the same way: a program set aside space for incoming data, more data arrived than the space could hold, and the overflow overwrote whatever sat next to it in memory. That is a buffer overflow. This program reads a name from the console, and reading input is the moment the program hands the operating system a memory location and a size limit so the typed bytes can be written there. Two obligations cover that moment, and one of them holds for every amount of input a successful read could deliver.

## The Lowered Input Path

`Console.readln` lowers to this, at [lines 5 through 15](../sample/targets/intermediates/07_output.mlir#L5-L15) of the lowered IR:

```mlir
func.func @Console.readln(%arg0: i32) -> memref<?xi8> {
  %v1 = arith.constant 0 : i64
  %v11 = arith.constant 1024 : index
  %v2 = memref.alloc(%v11) : memref<?xi8>
  %v3 = memref.extract_aligned_pointer_as_index %v2 : memref<?xi8> -> index
  %v4 = index.casts %v3 : index to i64
  %v5 = arith.constant 1024 : i64
  %v6 = func.call @read(%v1, %v4, %v5) : (i64, i64, i64) -> i64
  %v7 = index.casts %v6 : i64 to index
  %v8 = arith.constant 1 : index
  %v9 = arith.subi %v7, %v8 : index
```

A 1024-byte buffer is allocated, and `read` is called with fd 0 (standard input, the console), the buffer's pointer, and a count of 1024. The result `%v6` is how many bytes the kernel actually wrote. The code then subtracts one (dropping the trailing newline) and copies that many bytes into a right-sized buffer.

## The Static Bound

`read_bound` states: the count handed to the kernel (1024) is less than or equal to the allocation (1024). This is the contract that makes the syscall safe: the kernel writes at most `count` bytes, so the kernel can never write past this buffer. The C-era counterexample is `gets()`, which took no count at all and became the canonical buffer overflow.

## The Symbolic Bound

`read_copy_bound` is the one obligation in this repository with a variable in it:

```smt2
(declare-const r Int)
(assert (>= r 1))
(assert (<= r 1024))
(assert (= read_copy_bound (<= (- r 1) 1023)))
(assert (not read_copy_bound))
```

Read `r` as "whatever the kernel returns from a successful read." The premises admit every value from 1 to 1024, which is every successful outcome of this call. The obligation asserts the trimmed copy size `r - 1` stays within 1023 for all of them. cvc5's `unsat` covers the range at once, where a test suite would enumerate 1024 cases, and the same lemma appears in [`MemoryMap.v`](../targets/rocq/MemoryMap.v#L126) with an explicit `forall`:

```coq
Lemma read_copy_bound : forall r : Z, 1 <= r <= 1024 -> r - 1 <= 1023.
```

## The Boundary of the Proof

The premise `r >= 1` is the boundary of the proof. A `read` that returns 0 (end of input with nothing to deliver) sits outside the proven region: for `r = 0` the subtraction produces -1, and none of these obligations says what the allocation that follows does with it. The `r = 0` path is the next obligation to add.

Engineers who run serious solver workloads, SCIP and its relatives, know the cost curve of enumerating a space: every added variable multiplies the cases, and computation time follows the Cartesian product. The instinct transfers to testing, where covering an input range means running it. The quantified obligation above works from the other direction: `r` is symbolic, the range is a premise, and the decision procedure answers for all 1024 values in one query that costs microseconds. Adding a second symbolic input would add a variable to the formula, where enumeration would multiply the runs. The case count stops being the cost model.

## Checking This Chapter

```sh
sed -n '5,16p' ../sample/targets/intermediates/07_output.mlir
awk '/^; read_/,/\(reset\)/' ../targets/artifact_checks.smt2 | cvc5 --lang smt2 -
grep -n -A1 "read_copy_bound" ../targets/rocq/MemoryMap.v
```

Both bounds sit in the [exception report](../targets/artifact_checks.smt2), derived from the lowered IR — and that placement is itself a finding. The 1024 and the trimmed copy live today in the compiler's lowering path, not in platform source the PSG can see, so these obligations have no design-time twin: under the residency law they are detected leaks, on the record until the `readln` discipline moves into platform-library source. Each scope carries its `07_output.mlir` line in its header comment.
