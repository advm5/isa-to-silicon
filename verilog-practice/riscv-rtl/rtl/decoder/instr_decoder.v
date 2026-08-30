`include "instr_defs.vh"

module instr_decoder(
    input [31:0] instruction,

    output [4:0] rd,
    output [4:0] rs1,
    output [4:0] rs2,
    output [6:0] opcode,
    output [2:0] funct3,
    output [6:0] funct7,
    output reg [2:0] inst_type
);


    always @(*) begin
        case(opcode)
            `OP_R:      inst_type = `R;
            `OP_I:      inst_type = `I;
            `OP_LOAD:   inst_type = `I;
            `OP_STORE:  inst_type = `S;
            `OP_BRANCH: inst_type = `B;
            `OP_LUI:    inst_type = `U;
            `OP_AUIPC:  inst_type = `U;
            `OP_JAL:    inst_type = `J;
            `OP_JALR:   inst_type = `I;
            default:    inst_type = 3'bxxx;
        endcase
    end

    assign rd = instruction[11:7];
    assign rs1 = instruction[19:15];
    assign rs2 = instruction[24:20];
    
    assign opcode = instruction[6:0];
    assign funct3 = instruction[14:12];
    assign funct7 = instruction[31:25];

endmodule