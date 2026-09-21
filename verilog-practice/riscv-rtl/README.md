# Single-Cycle RV32I Processor

A simulation-oriented implementation of a single-cycle RISC-V RV32I processor in Verilog.

The processor is built from modular RTL components and verified using unit-level, instruction-level, and integrated datapath testbenches.

## Overview

This project implements a single-cycle processor supporting a defined subset of the RISC-V RV32I base instruction set.

The processor covers:

- Instruction fetch
- Instruction decoding
- Immediate generation
- Register-file access
- ALU execution
- Branch comparison
- Load/store operations
- Writeback
- PC and next-PC selection

The implementation is intentionally limited to a single-cycle processor. Features such as pipelining, privilege modes, traps, caches, and multicore execution are outside the scope of this project.

## Supported Instructions

### R-Type

| Instruction | Description |
|---|---|
| `ADD` | Add |
| `SUB` | Subtract |
| `SLL` | Logical left shift |
| `SLT` | Set less than, signed |
| `SLTU` | Set less than, unsigned |
| `XOR` | Bitwise XOR |
| `SRL` | Logical right shift |
| `SRA` | Arithmetic right shift |
| `OR` | Bitwise OR |
| `AND` | Bitwise AND |

### I-Type ALU

| Instruction | Description |
|---|---|
| `ADDI` | Add immediate |
| `SLLI` | Logical left shift immediate |
| `SLTI` | Set less than immediate, signed |
| `SLTIU` | Set less than immediate, unsigned |
| `XORI` | XOR immediate |
| `SRLI` | Logical right shift immediate |
| `SRAI` | Arithmetic right shift immediate |
| `ORI` | OR immediate |
| `ANDI` | AND immediate |

### Loads

| Instruction | Description |
|---|---|
| `LB` | Load byte, sign-extended |
| `LH` | Load halfword, sign-extended |
| `LW` | Load word |
| `LBU` | Load byte, zero-extended |
| `LHU` | Load halfword, zero-extended |

### Stores

| Instruction | Description |
|---|---|
| `SB` | Store byte |
| `SH` | Store halfword |
| `SW` | Store word |

### Branches

| Instruction | Description |
|---|---|
| `BEQ` | Branch if equal |
| `BNE` | Branch if not equal |
| `BLT` | Branch if less than, signed |
| `BGE` | Branch if greater than or equal, signed |
| `BLTU` | Branch if less than, unsigned |
| `BGEU` | Branch if greater than or equal, unsigned |

### Upper-Immediate

| Instruction | Description |
|---|---|
| `LUI` | Load upper immediate |
| `AUIPC` | Add upper immediate to PC |

### Jumps

| Instruction | Description |
|---|---|
| `JAL` | Jump and link |
| `JALR` | Jump and link register |

### Other

`FENCE` is decoded and handled using the current conservative control behavior.

`ECALL` and `EBREAK` are recognized by the decoder. Their architectural trap handling is outside the scope of this processor.

## RTL Components

The processor is divided into modular RTL components:

- **ALU** — arithmetic, logical, comparison, and shift operations
- **Register File** — 32 × 32-bit architectural registers
- **Instruction Decoder** — decodes supported instruction formats and operations
- **Immediate Generator** — generates instruction immediates
- **Control Unit** — generates datapath control signals
- **Branch Comparator** — performs signed and unsigned branch comparisons
- **Instruction Memory** — instruction storage for simulation
- **Data Memory** — byte-addressable data storage
- **Datapath** — integrates the processor components

## Register File

The register file contains 32 registers, each 32 bits wide.

The RISC-V `x0` register is hardwired to zero:

- Reads from `x0` always return `0`
- Writes to `x0` are ignored

This behavior is explicitly verified in the datapath tests.

## Memory Model

### Instruction Memory

Instruction memory is modeled directly in Verilog and populated by the testbenches during simulation.

### Data Memory

The data memory is:

- 4 KiB
- Byte-addressable
- Little-endian

Supported byte-address range:

```text
0x00000000 - 0x00000FFF
```

Byte, halfword, and word accesses are supported.

The current memory implementation permits misaligned accesses. This is an intentional project-level design choice.

Accesses extending beyond the supported 4 KiB region are outside the scope of the implementation.

## Control Flow

The processor supports:

- Sequential `PC + 4`
- Conditional branch targets
- `JAL` targets
- `JALR` targets

`JAL` and `JALR` write `PC + 4` to the destination register.

For `JALR`, bit 0 of the computed target address is cleared.

## Verification

Verification is organized at multiple levels.

### Unit-Level Verification

Individual RTL components have dedicated testbenches for:

- ALU operations
- Branch comparison
- Instruction decoding
- Immediate generation
- Instruction memory
- Data memory

### Datapath Verification

Focused datapath testbenches are organized by instruction class:

```text
tb/core/
├── datapath_tb.v
├── tb_common.vh
└── split/
    ├── rtype_tb.v
    ├── itype_tb.v
    ├── branch_tb.v
    ├── load_tb.v
    ├── store_tb.v
    ├── jump_tb.v
    ├── upper_tb.v
    ├── integrated_tb.v
    ├── fence_tb.v
    └── invalid_tb.v
```

The focused tests cover:

- All implemented R-type instructions
- All implemented I-type ALU instructions
- All six branch conditions
- Signed and unsigned comparisons
- Load sign extension and zero extension
- Byte, halfword, and word stores
- `JAL` and `JALR`
- JALR bit-0 clearing
- `LUI` and `AUIPC`
- Integrated multi-instruction execution
- `FENCE`
- Invalid-instruction behavior
- `x0` behavior
- Supported misaligned accesses
- Memory boundary and last-valid-address coverage

The original `datapath_tb.v` is retained as a comprehensive reference testbench.

## Scope and Limitations

This project intentionally stops at a single-cycle RV32I processor.

The following are outside the scope of the current implementation:

- Pipelining
- Forwarding
- Hazard detection
- Branch prediction
- Caches
- Cache coherence
- Multicore execution
- NoC/interconnect
- Interrupt handling
- Exception and trap handling
- Privilege modes
- CSRs
- Virtual memory
- Operating-system support
- Full-system simulation
- Peripheral devices

In particular, decoding an instruction is separate from implementing its complete architectural behavior.

`ECALL`, `EBREAK`, and invalid instructions are recognized by the decoder, but trap handling is not implemented because the processor does not contain the required privilege, CSR, exception, and trap-vector mechanisms.

Similarly, `FENCE` is decoded without implementing a larger memory-ordering subsystem.

## Tools

- Verilog
- Icarus Verilog
- GTKWave
- Yosys
- Git / GitHub

## Repository Structure

```text
.
├── rtl/
│   ├── common/
│   │   ├── alu_defs.vh
│   │   ├── branch_defs.vh
│   │   └── instr_defs.vh
│   ├── alu/
│   │   └── alu.v
│   ├── branch/
│   │   └── branch_compare.v
│   ├── core/
│   │   ├── control_unit.v
│   │   └── datapath.v
│   ├── decoder/
│   │   └── instr_decoder.v
│   ├── immediate/
│   │   └── imm_gen.v
│   ├── memory/
│   │   ├── data_memory.v
│   │   └── instruction_memory.v
│   └── regfile/
│       └── regfile.v
│
├── tb/
│   ├── alu/
│   │   └── alu_tb.v
│   ├── branch/
│   │   └── branch_compare_tb.v
│   ├── core/
│   │   ├── datapath_tb.v
│   │   ├── tb_common.vh
│   │   └── split/
│   │       ├── rtype_tb.v
│   │       ├── itype_tb.v
│   │       ├── branch_tb.v
│   │       ├── load_tb.v
│   │       ├── store_tb.v
│   │       ├── jump_tb.v
│   │       ├── upper_tb.v
│   │       ├── integrated_tb.v
│   │       ├── fence_tb.v
│   │       └── invalid_tb.v
│   ├── decoder/
│   │   └── instr_decoder_tb.v
│   ├── immediate/
│   │   └── imm_gen_tb.v
│   └── memory/
│       ├── data_memory_tb.v
│       └── instruction_memory_tb.v
│
└── README.md
```

## Project Status

**Complete within the defined project scope.**

The implementation has:

- A modular RTL datapath
- Support for the documented RV32I instructions
- Focused instruction-level verification
- Integrated execution verification
- Architectural edge-case coverage
- Explicitly documented scope boundaries

The project provides a foundation for studying more advanced processor microarchitecture and architectural simulation.
