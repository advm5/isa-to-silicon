# RISC-V 5-Stage Pipelined Processor

A Verilog implementation of a five-stage RV32I processor. This project extends the [single-cycle RISC-V processor](../riscv-rtl/README.md) in this repository with pipelining, forwarding, hazard detection and pipeline control-flow flushing.

## Architecture

The processor uses a conventional five-stage pipeline:

| Stage | Function |
|---|---|
| IF | Fetches instructions and maintains the program counter. |
| ID | Decodes instructions, reads register operands, generates immediates and control signals, resolves branches, and calculates branch and jump targets. |
| EX | Performs ALU operations. |
| MEM | Performs load and store operations. |
| WB | Selects and writes the final register result. |

The stages are separated by IF/ID, ID/EX, EX/MEM and MEM/WB pipeline registers.

## Data Forwarding

Forwarding is implemented separately for the EX and ID stages:

- EX source A and source B can receive a result from EX/MEM.
- EX source A and source B can receive a result from MEM/WB.
- An EX/MEM match takes priority over a MEM/WB match.
- Register zero is never forwarded or used as a producer match.
- ID source A and source B can receive EX/MEM or MEM/WB values for the early branch/JALR comparator.
- The ID/EX register stage also includes a write-back-to-ID value bypass for register operands.
- A load in EX/MEM is not forwarded to either the EX-stage operands or the ID-stage comparator. Hazard detection stalls dependent consumers until the load result can be forwarded from MEM/WB.

## Hazard and Stall Policy

The producer/consumer stall table where all rows assume adjacent instructions is:

| Producer | Consumer | Stall count |
|---|---|---:|
| ALU | ALU | 0 |
| Load | ALU or address calculation | 1 |
| ALU | Branch or JALR in ID | 1 |
| Load | Branch or JALR in ID | 2 |
| Load | Store | 1 |

The branch and jump policy is:

- Branches are resolved in ID.
- The processor predicts not taken, so sequential fetching continues for a not-taken branch.
- A taken branch redirects the PC and flushes the next sequential instruction before it enters ID; the branch itself continues through ID/EX.
- JAL and JALR redirect in ID and flush the sequential instruction.
- JALR clears target bit zero before using the target address.
- The control-flow flush costs one pipeline bubble.
- An ALU result needed by a branch or JALR in the immediately following instruction causes one stall before redirecting. This is the known ALU-to-branch/JALR limitation of resolving control flow in ID.

## Instruction Coverage

The design supports the base integer RV32I instruction groups listed below.

### Arithmetic and logical

- R-type: `ADD`, `SUB`, `SLL`, `SLT`, `SLTU`, `XOR`, `SRL`, `SRA`, `OR`, `AND`
- I-type: `ADDI`, `SLTI`, `SLTIU`, `XORI`, `ORI`, `ANDI`, `SLLI`, `SRLI`, `SRAI`

### Loads and stores

- Loads: `LB`, `LH`, `LW`, `LBU`, `LHU`
- Stores: `SB`, `SH`, `SW`
- Loads and stores use little-endian byte ordering in the data memory.
- Signed loads sign extend; unsigned loads zero extend.

### Upper, control flow and system-shaped instructions

- `LUI`, `AUIPC`
- `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`
- `JAL`, `JALR`
- `FENCE` is decoded, but no larger memory-ordering operation is implemented.
- `ECALL` and `EBREAK` are decoded, but no architectural trap or exception behavior is implemented.

### Not implemented

- CSR instructions and CSR state
- Privilege modes
- Traps, interrupts and trap vectors
- Misalignment exceptions
- Full system or OS support

## Test and Verification Structure

Stage and unit testbenches remain in their owning directories:

- IF, IF/ID, ID, ID/EX, EX, EX/MEM, MEM, MEM/WB and WB
- Forwarding unit
- Hazard detection unit

Top-level testbenches are grouped by behavior:

| Testbench | Coverage |
|---|---|
| [top/tb/riscv_pipeline_smoke_tb.v](top/tb/riscv_pipeline_smoke_tb.v) | Short end-to-end sanity test. |
| [top/riscv_pipeline_tb.v](top/riscv_pipeline_tb.v) | 78-case comprehensive pipeline suite. |
| [top/tb/datapath-tb/merged_datapath_tb.v](top/tb/datapath-tb/merged_datapath_tb.v) | Forwarding and load/store datapath scenarios. |
| [top/tb/controlflow-tb/merged_controlflow_tb.v](top/tb/controlflow-tb/merged_controlflow_tb.v) | Branch, JAL/JALR, wrong-path and stall/flush interaction scenarios. |

The original segregated testbenches remain under `segregated-tb/` directories during the transition.

The comprehensive suite reports:

- 78 tests run
- 0 functional failures
- 0 timing mismatches
- 75 calibration/asserted timing cases plus 3 cases using `chk = 0`

Three cases intentionally do not assert a stall/flush count:

- `lu_store_data`: load result used as store data, measured at 1 stall
- `lu_x0_destination`: destination is register zero, measured at 0 stalls
- `bubble_sort_6`: program-level case, measured as 70 stall/flush cycles

The remaining asserted cases use the hazard table above. Flushes and stalls are counted separately when the optional signal counters are compiled.

## Repository Layout

```text
riscv-rtl-pipelined/
├── if/
├── if-id/
├── id/
├── id-ex/
├── ex/
├── ex-mem/
├── mem/
├── mem-wb/
├── wb/
├── forward/
├── hazard/
├── top/
│   ├── riscv_pipeline.v
│   ├── riscv_pipeline_tb.v
│   └── tb/
│       ├── riscv_pipeline_smoke_tb.v
│       ├── datapath-tb/
│       │   ├── segregated-tb/
│       │   └── merged_datapath_tb.v
│       └── controlflow-tb/
│           ├── segregated-tb/
│           └── merged_controlflow_tb.v
└── README.md
```

## Running the Tests

Run these commands from `riscv-rtl-pipelined/`.

### Smoke test

```bash
iverilog -g2012 -I ../riscv-rtl/rtl/common -o /tmp/riscv_smoke \
  ../riscv-rtl/rtl/alu/alu.v \
  ../riscv-rtl/rtl/branch/branch_compare.v \
  ../riscv-rtl/rtl/core/control_unit.v \
  ../riscv-rtl/rtl/decoder/instr_decoder.v \
  ../riscv-rtl/rtl/immediate/imm_gen.v \
  ../riscv-rtl/rtl/memory/data_memory.v \
  ../riscv-rtl/rtl/memory/instruction_memory.v \
  ../riscv-rtl/rtl/regfile/regfile.v \
  if/if_stage.v if-id/if_id_reg.v id/id_stage.v id-ex/id_ex_reg.v \
  ex/ex_stage.v ex-mem/ex_mem_reg.v mem/mem_stage.v mem-wb/mem_wb_reg.v \
  wb/wb_stage.v forward/forwarding_unit.v hazard/hazard_detection_unit.v \
  top/riscv_pipeline.v top/tb/riscv_pipeline_smoke_tb.v

vvp /tmp/riscv_smoke
```

### Comprehensive 78-case suite

```bash
iverilog -g2012 -I ../riscv-rtl/rtl/common -o /tmp/riscv_pipeline \
  ../riscv-rtl/rtl/alu/alu.v \
  ../riscv-rtl/rtl/branch/branch_compare.v \
  ../riscv-rtl/rtl/core/control_unit.v \
  ../riscv-rtl/rtl/decoder/instr_decoder.v \
  ../riscv-rtl/rtl/immediate/imm_gen.v \
  ../riscv-rtl/rtl/memory/data_memory.v \
  ../riscv-rtl/rtl/memory/instruction_memory.v \
  ../riscv-rtl/rtl/regfile/regfile.v \
  if/if_stage.v if-id/if_id_reg.v id/id_stage.v id-ex/id_ex_reg.v \
  ex/ex_stage.v ex-mem/ex_mem_reg.v mem/mem_stage.v mem-wb/mem_wb_reg.v \
  wb/wb_stage.v forward/forwarding_unit.v hazard/hazard_detection_unit.v \
  top/riscv_pipeline.v top/riscv_pipeline_tb.v

vvp /tmp/riscv_pipeline
```

## Tools

- Verilog HDL
- Icarus Verilog
- VS Code / Linux