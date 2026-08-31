# The Compliance View

An auditor reading this repository will not start with obligation names. Security review runs on shared taxonomies, and the one that matters most here is CWE, the Common Weakness Enumeration: a public catalog of weakness classes maintained by MITRE under CISA sponsorship. Its companion CVE catalogs specific vulnerabilities found in specific products. CWE names the classes that cause them, so CWE-787 is "out-of-bounds write" as a category rather than any particular bug. Risk assessments, CVE records, advisory formats, and static-analysis tools speak this vocabulary, in the EU as well as the US.

Every obligation in the ledger carries a `refs` field with the CWE ids it bears on. The mapping is generated in the compiler with the obligation, appears in [`06a_obligations.json`](../sample/targets/intermediates/06a_obligations.json) and [`ledger.json`](../targets/ledger.json), and shows as the CWE column in the demo output.

| CWE | weakness class | discharged by | chapter |
| --- | --- | --- | --- |
| CWE-131 | incorrect calculation of buffer size | `storage_*` | [1](01-one-string-three-obligations.md) |
| CWE-170 | improper null termination | `sentinel_*` | [1](01-one-string-three-obligations.md) |
| CWE-787 | out-of-bounds write | `view_*`, `layout_user_strings`, `rodata_map`, `read_copy_bound` | [1](01-one-string-three-obligations.md), [2](02-the-memory-map.md), [4](04-the-input-bounds.md) |
| CWE-125 | out-of-bounds read | `layout_user_strings`, `rodata_map` | [2](02-the-memory-map.md) |
| CWE-120 | buffer copy without checking size of input | `read_bound`, `read_copy_bound` | [4](04-the-input-bounds.md) |

## The Stitching

A compliance claim is a class-level statement. The ledger substantiates it by aggregation: pivot the obligations by `refs` and each weakness class resolves to a list of named proofs, each carrying a source position, a solver verdict, and a certificate. CWE-170, taken alone, resolves to four record sentinels — each dispatched twice, certified twice, and reconciled against the emitted bytes — plus one artifact-side leak sentinel for the platform newline, `unsat` and certified but flagged as unpaired. The pairing state travels with the row: an assessor sees not only that each fact holds, but whether it was authored where the design says facts are authored. That is what a checked box looks like when it unfolds: a taxonomy id at the top, machine-checked rows underneath, and the chapters of this trace as the explanation between them.

The aggregation inherits chapter 5's edges. Discharging these obligations does not make the program free of CWE-787. It makes the named surface evidenced, with the boundary stated in the [Not Claimed list](05-memory-safety.md). An assessor receives both together: the evidence and its edges, in place of a narrative about either.

For the reviewer assembling a risk assessment, the difference is workflow. A conventional file cites a coding standard and attaches prose. This ledger regenerates with every build, carries the taxonomy ids the assessment already uses, and each id resolves to checked rows rather than paragraphs. Evidence that arrives pre-stitched to the reviewer's own vocabulary is evidence that gets read.

## Checking This Chapter

```sh
jq -r '.obligations[] | select(.refs | index("CWE-787")) | .id' ../sample/targets/intermediates/06a_obligations.json
jq -r '.obligations[] | select(.refs | index("CWE-120")) | [.id, .source] | @tsv' ../targets/ledger.json
grep -c "CWE-170" ../sample/targets/intermediates/06a_obligations.json ../targets/ledger.json
```

The first command is the pivot for one weakness class over the design-time ledger. The second shows the input-bound obligations with their positions in the lowered IR. The third counts the null-termination evidence across both sets.
