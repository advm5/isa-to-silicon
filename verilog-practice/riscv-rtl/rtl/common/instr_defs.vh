// Instruction types
`define R 3'b000
`define I 3'b001
`define S 3'b010
`define B 3'b011
`define U 3'b100
`define J 3'b101

// RV32I opcodes
`define OP_R      7'b0110011
`define OP_I      7'b0010011
`define OP_LOAD   7'b0000011
`define OP_STORE  7'b0100011
`define OP_BRANCH 7'b1100011
`define OP_LUI    7'b0110111
`define OP_AUIPC  7'b0010111
`define OP_JAL    7'b1101111
`define OP_JALR   7'b1100111

// Instruction Ids
`define INST_ADD 6'b000000
`define INST_SUB 6'b000001
`define INST_SLL 6'b000010
`define INST_SLT 6'b000011
`define INST_SLTU 6'b000100
`define INST_XOR 6'b000101
`define INST_SRL 6'b000110
`define INST_SRA 6'b000111
`define INST_OR 6'b001000
`define INST_AND 6'b001001

`define INST_ADDI 6'b001010
`define INST_SLTI 6'b001011
`define INST_SLTIU 6'b001100
`define INST_XORI 6'b001101
`define INST_ORI 6'b001110
`define INST_ANDI 6'b001111
`define INST_SLLI 6'b010000
`define INST_SRLI 6'b010001
`define INST_SRAI 6'b010010


`define INST_INVALID 6'b111111