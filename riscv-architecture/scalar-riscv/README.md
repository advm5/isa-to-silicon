\# Scalar RISC-V Assembly Analysis



Annotated comparison of a 4×4 matrix multiplication compiled at `-O0` vs `-O2`

using `riscv64-unknown-elf-gcc` and simulated on Spike (v1.1.1-dev).



\## Key Finding

O2 reduces inner-loop memory operations from 9 to 3 per iteration via strength

reduction (pointer increments replacing index-recomputation) and full register

residency despite a modest difference in total dynamic instruction count.



\## Contents

\- `matmul.c` — source

\- `matmul-assembly/` — pre-linker (`-S`) and post-linker (`objdump -d`) outputs

\- `profiling-output/` — Spike histogram, cache, and commit logs

\- `tools/` — awk function-diff script, histogram and commit-log parsers

