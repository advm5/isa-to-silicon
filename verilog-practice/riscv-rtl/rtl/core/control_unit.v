`include "instr_defs.vh"
`include "alu_defs.vh"
`include "branch_defs.vh"

module control_unit(
    input [5:0] inst_id,

    output reg [1:0] mem_size,
    output reg mem_unsigned,

    output reg mem_read,
    output reg mem_write,
    output reg write_en,

    output reg alu_a_sel,
    output reg alu_b_sel,

    output reg [1:0] write_back_sel,
    output reg [1:0] pc_sel,

    output reg [2:0] branch_cntrl,

    output reg [3:0] alu_cntrl
);

    always @(*) begin
        mem_size = `MEM_WORD;
        mem_unsigned = 1'b0;
        mem_read       = 1'b0;
        mem_write      = 1'b0;
        write_en       = 1'b0;
        alu_a_sel      = 1'b0;
        alu_b_sel      = 1'b0;
        write_back_sel = 2'b00;
        pc_sel         = 2'b00;
        branch_cntrl   = 3'b000;

        case (inst_id)

            `INST_ADD,
            `INST_SUB,
            `INST_SLL,
            `INST_SLT,
            `INST_SLTU,
            `INST_XOR,
            `INST_SRL,
            `INST_SRA,
            `INST_OR,
            `INST_AND: begin
                write_en = 1'b1;
            end

            `INST_ADDI,
            `INST_SLTI,
            `INST_SLTIU,
            `INST_XORI,
            `INST_ORI,
            `INST_ANDI,
            `INST_SLLI,
            `INST_SRLI,
            `INST_SRAI: begin
                alu_b_sel = 1'b1;
                write_en  = 1'b1;
            end

            `INST_LB: begin
                alu_b_sel      = 1'b1;
                mem_read       = 1'b1;
                mem_size       = `MEM_BYTE;
                mem_unsigned   = 1'b0;
                write_back_sel = 2'b01;
                write_en       = 1'b1;
            end

            `INST_LBU: begin
                alu_b_sel      = 1'b1;
                mem_read       = 1'b1;
                mem_size       = `MEM_BYTE;
                mem_unsigned   = 1'b1;
                write_back_sel = 2'b01;
                write_en       = 1'b1;
            end

            `INST_LH: begin
                alu_b_sel      = 1'b1;
                mem_read       = 1'b1;
                mem_size       = `MEM_HALF;
                mem_unsigned   = 1'b0;
                write_back_sel = 2'b01;
                write_en       = 1'b1;
            end

            `INST_LHU: begin
                alu_b_sel      = 1'b1;
                mem_read       = 1'b1;
                mem_size       = `MEM_HALF;
                mem_unsigned   = 1'b1;
                write_back_sel = 2'b01;
                write_en       = 1'b1;
            end

            `INST_LW: begin
                alu_b_sel      = 1'b1;
                mem_read       = 1'b1;
                mem_size       = `MEM_WORD;
                mem_unsigned   = 1'b0;
                write_back_sel = 2'b01;
                write_en       = 1'b1;
            end

            `INST_SB: begin
                alu_b_sel  = 1'b1;
                mem_write  = 1'b1;
                mem_size   = `MEM_BYTE;
            end

            `INST_SH: begin
                alu_b_sel  = 1'b1;
                mem_write  = 1'b1;
                mem_size   = `MEM_HALF;
            end

            `INST_SW: begin
                alu_b_sel  = 1'b1;
                mem_write  = 1'b1;
                mem_size   = `MEM_WORD;
            end

            `INST_BEQ: begin
                pc_sel       = 2'b01;
                branch_cntrl = `BEQ;
            end

            `INST_BNE: begin
                pc_sel       = 2'b01;
                branch_cntrl = `BNE;
            end

            `INST_BLT: begin
                pc_sel       = 2'b01;
                branch_cntrl = `BLT;
            end

            `INST_BGE: begin
                pc_sel       = 2'b01;
                branch_cntrl = `BGE;
            end

            `INST_BLTU: begin
                pc_sel       = 2'b01;
                branch_cntrl = `BLTU;
            end

            `INST_BGEU: begin
                pc_sel       = 2'b01;
                branch_cntrl = `BGEU;
            end

            `INST_LUI: begin
                write_back_sel = 2'b11;
                write_en       = 1'b1;
            end

            `INST_AUIPC: begin
                alu_a_sel = 1'b1;
                alu_b_sel = 1'b1;
                write_en  = 1'b1;
            end

            `INST_JAL: begin
                pc_sel         = 2'b11;
                write_back_sel = 2'b10;
                write_en       = 1'b1;
            end

            `INST_JALR: begin
                alu_b_sel      = 1'b1;
                pc_sel         = 2'b10;
                write_back_sel = 2'b10;
                write_en       = 1'b1;
            end

            default: begin
            end

        endcase
    end

    always @(*) begin
        alu_cntrl = `ALU_ADD;

        case (inst_id)

            `INST_ADD,
            `INST_ADDI,
            `INST_LB,
            `INST_LH,
            `INST_LW,
            `INST_LBU,
            `INST_LHU,
            `INST_SB,
            `INST_SH,
            `INST_SW,
            `INST_AUIPC,
            `INST_JALR:
                alu_cntrl = `ALU_ADD;

            `INST_SUB:
                alu_cntrl = `ALU_SUB;

            `INST_SLL,
            `INST_SLLI:
                alu_cntrl = `ALU_SLL;

            `INST_SLT,
            `INST_SLTI:
                alu_cntrl = `ALU_SLT;

            `INST_SLTU,
            `INST_SLTIU:
                alu_cntrl = `ALU_SLTU;

            `INST_XOR,
            `INST_XORI:
                alu_cntrl = `ALU_XOR;

            `INST_SRL,
            `INST_SRLI:
                alu_cntrl = `ALU_SRL;

            `INST_SRA,
            `INST_SRAI:
                alu_cntrl = `ALU_SRA;

            `INST_OR,
            `INST_ORI:
                alu_cntrl = `ALU_OR;

            `INST_AND,
            `INST_ANDI:
                alu_cntrl = `ALU_AND;

            default:
                alu_cntrl = `ALU_ADD;

        endcase
    end

endmodule