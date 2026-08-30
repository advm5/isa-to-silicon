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