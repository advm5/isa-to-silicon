`include "instr_defs.vh"

task write_instr;
    input [31:0] address;
    input [31:0] instruction;
    begin
        uut.instruction_memory_unit.memory[address >> 2] = instruction;
    end
endtask

task check_reg;
    input [4:0] reg_num;
    input [31:0] expected;
    begin
        #1;
        if (uut.regfile_unit.registers[reg_num] !== expected)
            $display("FAIL: x%0d expected %h, got %h",
                     reg_num,
                     expected,
                     uut.regfile_unit.registers[reg_num]);
        else
            $display("PASS: x%0d = %h",
                     reg_num,
                     uut.regfile_unit.registers[reg_num]);
    end
endtask

function [31:0] make_i;
    input [11:0] imm;
    input [4:0] rs1;
    input [2:0] funct3;
    input [4:0] rd;

    begin
        make_i = {
            imm,
            rs1,
            funct3,
            rd,
            `OP_I
        };
    end
endfunction

function [31:0] make_r;
    input [6:0] funct7;
    input [4:0] rs2;
    input [4:0] rs1;
    input [2:0] funct3;
    input [4:0] rd;

    begin
        make_r = {
            funct7,
            rs2,
            rs1,
            funct3,
            rd,
            `OP_R
        };
    end
endfunction

function [31:0] make_jal;
    input [20:0] imm;
    input [4:0] rd;

    begin
        make_jal = {
            imm[20],
            imm[10:1],
            imm[11],
            imm[19:12],
            rd,
            `OP_JAL
        };
    end
endfunction

function [31:0] make_jalr;
    input [11:0] imm;
    input [4:0] rs1;
    input [4:0] rd;

    begin
        make_jalr = {
            imm,
            rs1,
            3'b000,
            rd,
            `OP_JALR
        };
    end
endfunction