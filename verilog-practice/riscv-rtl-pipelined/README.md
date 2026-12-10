# RISC-V 5-Stage Pipelined Processor

A Verilog implementation of a 5-stage pipelined RISC-V processor, developed as an extension of my single-cycle RISC-V processor.

## Architecture

The processor follows a conventional five-stage pipeline:

| Stage | Description |
|---|---|
| IF – Instruction Fetch | Fetches instructions and maintains the program counter. |
| ID – Instruction Decode | Decodes instructions, reads register operands, generates immediates and control signals. |
| EX – Execute | Performs ALU operations, evaluates branches and calculates jump targets. |
| MEM – Memory Access | Handles load and store operations. |
| WB – Write Back | Writes results back to the register file. |

Pipeline registers separate the five stages:

- IF/ID
- ID/EX
- EX/MEM
- MEM/WB

## Implemented Features

- Five-stage pipelined datapath.
- Instruction decoding and immediate generation.
- ALU operations and branch comparisons.
- Register file integration.
- Data forwarding to resolve data dependencies.
- Hazard detection and load-use stall handling.
- Branch, JAL and JALR control-flow handling.
- Pipeline flushing to discard wrong-path instructions.
- Load and store operations.
- Write-back handling for ALU results, memory data and jump return addresses.

## Verification

The processor was verified using Icarus Verilog testbenches and GTKWave for waveform inspection.

### Datapath Tests

| Testbench | Verification |
|---|---|
| `combined_forwarding_test.v` | Simultaneous operand forwarding and forwarding priority. |
| `load_use.v` | Load-use dependency and stall handling. |
| `load_branch.v` | Load-to-branch dependency. |
| `load_store.v` | Load-to-store data forwarding. |
| `load_store_load.v` | Load-to-store address dependency. |

### Control-Flow Tests

| Testbench | Verification |
|---|---|
| `branch_conditions_tb.v` | Taken and not-taken cases for all six branch conditions. |
| `back_to_back.v` | Consecutive branches and jumps, including wrong-path flushing and return-address handling. |
| `jalr_tb.v` | JALR target calculation, alignment and wrong-path flushing. |
| `stall_flush_interaction_tb.v` | Interaction between load-use stalls and branch flushing. |

All listed integration tests passed.

## Tools Used

- Verilog HDL
- Icarus Verilog
- VS Code
- WSL2 / Ubuntu

## Repository Structure

The repository is organized by pipeline stage and supporting components. Testbenches are grouped separately by the behaviour they verify.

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
└── top/
    ├──  riscv_pipeline.v
    └── tb/
        ├── datapath-tb/
        └── controlflow-tb/
```

## Running the Tests

Compile the relevant testbench along with the required RTL source files using Icarus Verilog:

```bash
iverilog -g2012 -I <include_directory> -o <simulation_output> <source_files>
```

Run the generated simulation:

```bash
vvp <simulation_output>
```

Waveforms can be inspected using GTKWave when `$dumpfile` and `$dumpvars` are enabled in the testbench.

## Scope

This project focuses on implementing and verifying the functional behaviour of a five-stage RISC-V pipeline, particularly data dependencies, forwarding, hazard handling and control-flow changes.

It builds upon the earlier single-cycle RISC-V processor implementation.