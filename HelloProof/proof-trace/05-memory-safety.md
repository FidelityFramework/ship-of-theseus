# Memory Safety

In Python or C#, a runtime stands between your code and memory: bounds checks and garbage collection make a large category of failure nearly impossible to write. Native code runs without that cushion. The speed comes from the absence, and so do the decades of security incidents that C and C++ made famous.

Memory safety is the property that a program touches only memory it owns. Its absence is the defect class behind buffer overflows and most remotely exploitable vulnerabilities: Microsoft and Google have each reported that about 70 percent of their serious security bugs trace to memory safety defects. In safety-critical industries the cost is paid a second time at certification, where assurance rests on process: testing hours, reviews, and evidence assembled by hand into a paper trail (in aerospace, the DO-178C evidence chain).

This repository produces its safety argument as machine-checkable objects with each build, in a form an independent reviewer can re-derive. Chapter 6 lists what a reviewer still has to trust.

This program's memory safety splits into three layers with different enforcement. This chapter states what each layer establishes, then lists what is not claimed.

## By Construction

The language removes the spelling for several defect classes. Clef has no null references, so a null dereference cannot be written. Strings are length-carried views, so finding the end of a string involves no scanning and no arithmetic on sentinels. This program contains no pointer arithmetic and no manual deallocation. These properties hold at the source level before any obligation exists, and the obligations in this repository do a different job: they check that the compiled artifacts preserved those properties at named points. The re-discharge of chapter 3 is that check for the string discipline, and the ELF reproof of chapter 2 is that check for the final layout.

## Verified in the Artifacts

The obligations establish, about this compilation's outputs:

- Every static string write is in bounds. Per string, the view passed to `write` equals the logical length and sits strictly inside the storage ([chapter 1](01-one-string-three-obligations.md)). The syscall count equals the view size, so no write path reads past its string.
- The string constants occupy disjoint ranges that tile `.rodata` exactly, with the glibc stamp and the zero-filled alignment paddings accounted, byte for byte ([chapter 2](02-the-memory-map.md)).
- The kernel's write into process memory is bounded by the allocation it targets (`read_bound`), and the trimmed copy stays in bounds for every successful read (`read_copy_bound`, [chapter 4](04-the-input-bounds.md)).

## Enforced at Runtime

The string constants sit in a read-only mapping. `readelf -lW` on the binary shows `.rodata` in a LOAD segment with flags `R` and nothing else:

```text
LOAD  0x002000 0x0000000000402000 ... 0x000250 0x000250 R  0x1000
```

A write aimed at any of these proven-disjoint extents faults at the MMU. The proofs describe the map, and the page permissions defend it.

## Not Claimed

- Whole-program spatial safety. The copy loop inside `Console.readln` indexes buffers with runtime values, and no obligation covers those accesses today.
- The `r = 0` input path. Chapter 4 marks it as outside the proven region.
- Temporal safety in general. This binary never frees memory, so use-after-free cannot arise in it, and that is an observation about this program rather than a guarantee mechanism. The deterministic memory management in the framework's design docs is design-stage work.
- Leak freedom. The 1024-byte read buffer is never reclaimed. A leak is a resource property, and no obligation here addresses it.
- Compiler correctness. Today the re-discharge and the ELF reproof validate this compilation's outputs, per artifact. The correctness proof itself comes after self-hosting.

The verified surface grows by adding obligations.

For the person pricing assurance: evidence of this kind is normally produced by specialists late in a program and assembled by hand into a certification package. Here it regenerates with every build, in a form an outside reviewer can re-derive with independent tools. Assurance becomes a property of the build rather than a project scheduled beside it.

## Checking This Chapter

```sh
readelf -lW ../sample/targets/helloworld | grep -B1 -A1 rodata
cvc5 ../targets/artifact_checks.smt2 | grep -c unsat   # 3: 2 unverified-behavior checks + rodata_map
sed -n '17,24p' ../sample/targets/intermediates/07_output.mlir
```

The third command prints the copy loop from the Not Claimed list, so you can see an unverified access next to the verified ones.
