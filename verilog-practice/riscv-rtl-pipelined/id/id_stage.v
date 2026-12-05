`include "instr_defs.vh"

module id_stage (
    input [31:0] instruction,

    output [4:0] rd,
    output [4:0] rs1,
    output [4:0] rs2,

    output reg rs1_used,
    output reg rs2_used,

    output [31:0] immediate,
    output [5:0] inst_id,
    output [2:0] inst_type,

    output [1:0] mem_size,
    output mem_unsigned,
    output mem_read,
    output mem_write,
    output reg_write,
    output alu_a_sel,
    output alu_b_sel,
    output [1:0] write_back_sel,
    output [1:0] pc_sel,
    output [2:0] branch_cntrl,
    output [3:0] alu_cntrl
);

    wire [6:0] opcode;
    wire [2:0] funct3;
    wire [6:0] funct7;

    instr_decoder decoder_unit (
        .instruction(instruction),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        .inst_type(inst_type),
        .inst_id(inst_id)
    );

    imm_gen imm_gen_unit (
        .instruction(instruction),
        .inst_type(inst_type),
        .immediate(immediate)
    );

    control_unit control_unit_unit (
        .inst_id(inst_id),
        .mem_size(mem_size),
        .mem_unsigned(mem_unsigned),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .write_en(reg_write),
        .alu_a_sel(alu_a_sel),
        .alu_b_sel(alu_b_sel),
        .write_back_sel(write_back_sel),
        .pc_sel(pc_sel),
        .branch_cntrl(branch_cntrl),
        .alu_cntrl(alu_cntrl)
    );

    always @(*) begin

        rs1_used = 1'b0;
        rs2_used = 1'b0;

        case (opcode)

            // R-type
            `OP_R: begin
                rs1_used = 1'b1;
                rs2_used = 1'b1;
            end

            // I-type arithmetic, loads and JALR
            `OP_I,
            `OP_LOAD,
            `OP_JALR: begin
                rs1_used = 1'b1;
            end

            // Stores and branches
            `OP_STORE,
            `OP_BRANCH: begin
                rs1_used = 1'b1;
                rs2_used = 1'b1;
            end

            // LUI, AUIPC, JAL, FENCE, SYSTEM
            default: begin
                rs1_used = 1'b0;
                rs2_used = 1'b0;
            end

        endcase

    end
        

endmodule
