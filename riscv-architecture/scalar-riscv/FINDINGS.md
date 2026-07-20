## Assembly Structure

|| -O0 | -O2 |
|---|---|---|
| Loop counter storage | Stack (-20(s0), -24(s0), -28(s0)) | Registers only |
| Address computation | slli + ld + add, recomputed 3× per iteration | Pointer increment (addi +4/+16) |
| Memory ops per inner iteration | 9 (loads/stores) | 3 (2 loads + 1 store) |
| Loop bound check | Reload counter, compare against li 3 | Pointer equality (bne a5,t3) |

## Key Observation
Total dynamic instruction count differs by only ~78 instructions (5765 vs 5687)
despite a ~66% reduction in inner-loop memory operations — because O2's savings
are concentrated in the hot path, and the absolute iteration count (4×4×4=64)
is too small to amplify the per-iteration savings into a large aggregate delta.

## Profiling
Generated via `spike -g pk` (histogram) and `spike --ic=64:4:64 --dc=64:4:64 pk`
(cache simulation). Raw output files excluded, regenerate with tools mentioned in README.