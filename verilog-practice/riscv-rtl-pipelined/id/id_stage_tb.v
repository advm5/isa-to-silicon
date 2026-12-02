`include "instr_defs.vh"
`include "alu_defs.vh"
`include "branch_defs.vh"

module id_stage_tb;

    reg [31:0] instruction;

    wire [4:0] rd, rs1, rs2;
    wire [31:0] immediate;
    wire [5:0] inst_id;
    wire [2:0] inst_type;

    wire [1:0] mem_size;
    wire mem_unsigned, mem_read, mem_write, reg_write;
    wire alu_a_sel, alu_b_sel;
    wire [1:0] write_back_sel;
    wire [1:0] pc_sel;
    wire [2:0] branch_cntrl;
    wire [3:0] alu_cntrl;

    integer errors = 0;

    id_stage uut (
        .instruction(instruction),

        .rd(rd),
        .rs1(rs1),
        .rs2(rs2),
        .immediate(immediate),
        .inst_id(inst_id),
        .inst_type(inst_type),

        .mem_size(mem_size),
        .mem_unsigned(mem_unsigned),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .reg_write(reg_write),

        .alu_a_sel(alu_a_sel),
        .alu_b_sel(alu_b_sel),
        .write_back_sel(write_back_sel),

        .pc_sel(pc_sel),
        .branch_cntrl(branch_cntrl),
        .alu_cntrl(alu_cntrl)
    );

    task check_decode;
        input [5:0] expected_id;
        input [2:0] expected_type;
        begin
            if (inst_id !== expected_id ||
                inst_type !== expected_type ||
                rd !== instruction[11:7] ||
                rs1 !== instruction[19:15] ||
                rs2 !== instruction[24:20]) begin

                $display("FAIL: Decoder outputs");
                $display("  inst_id:  expected %b, got %b",
                         expected_id, inst_id);
                $display("  inst_type: expected %b, got %b",
                         expected_type, inst_type);
                $display("  rd/rs1/rs2: got %d/%d/%d",
                         rd, rs1, rs2);

                errors = errors + 1;
            end
        end
    endtask

task check_immediate;
    input [31:0] expected;
    begin
        if (immediate !== expected) begin
            $display("FAIL: immediate expected %h, got %h",
                     expected, immediate);
            errors = errors + 1;
        end
    end
endtask


task check_control;
    input [1:0] expected_mem_size;
    input expected_mem_unsigned;
    input expected_mem_read;
    input expected_mem_write;
    input expected_reg_write;
    input expected_alu_a_sel;
    input expected_alu_b_sel;
    input [1:0] expected_write_back_sel;
    input [1:0] expected_pc_sel;
    input [2:0] expected_branch_cntrl;
    input [3:0] expected_alu_cntrl;

    begin
        if (mem_size !== expected_mem_size) begin
            $display("FAIL: mem_size expected %b, got %b",
                     expected_mem_size, mem_size);
            errors = errors + 1;
        end

        if (mem_unsigned !== expected_mem_unsigned) begin
            $display("FAIL: mem_unsigned expected %b, got %b",
                     expected_mem_unsigned, mem_unsigned);
            errors = errors + 1;
        end

        if (mem_read !== expected_mem_read) begin
            $display("FAIL: mem_read expected %b, got %b",
                     expected_mem_read, mem_read);
            errors = errors + 1;
        end

        if (mem_write !== expected_mem_write) begin
            $display("FAIL: mem_write expected %b, got %b",
                     expected_mem_write, mem_write);
            errors = errors + 1;
        end

        if (reg_write !== expected_reg_write) begin
            $display("FAIL: reg_write expected %b, got %b",
                     expected_reg_write, reg_write);
            errors = errors + 1;
        end

        if (alu_a_sel !== expected_alu_a_sel) begin
            $display("FAIL: alu_a_sel expected %b, got %b",
                     expected_alu_a_sel, alu_a_sel);
            errors = errors + 1;
        end

        if (alu_b_sel !== expected_alu_b_sel) begin
            $display("FAIL: alu_b_sel expected %b, got %b",
                     expected_alu_b_sel, alu_b_sel);
            errors = errors + 1;
        end

        if (write_back_sel !== expected_write_back_sel) begin
            $display("FAIL: write_back_sel expected %b, got %b",
                     expected_write_back_sel, write_back_sel);
            errors = errors + 1;
        end

        if (pc_sel !== expected_pc_sel) begin
            $display("FAIL: pc_sel expected %b, got %b",
                     expected_pc_sel, pc_sel);
            errors = errors + 1;
        end

        if (branch_cntrl !== expected_branch_cntrl) begin
            $display("FAIL: branch_cntrl expected %b, got %b",
                     expected_branch_cntrl, branch_cntrl);
            errors = errors + 1;
        end

        if (alu_cntrl !== expected_alu_cntrl) begin
            $display("FAIL: alu_cntrl expected %b, got %b",
                     expected_alu_cntrl, alu_cntrl);
            errors = errors + 1;
        end
    end
endtask

    initial begin

        // ADD x1, x2, x3
        instruction = 32'h003100B3;
        #1;
        check_decode(`INST_ADD, `R);
        check_immediate(32'h00000000);
        check_control(
            `MEM_WORD, 0, 0, 0, 1,
            0, 0, 2'b00, 2'b00, 3'b000, `ALU_ADD
        );

        // ADDI x1, x2, -4
        instruction = 32'hFFC10093;
        #1;
        check_decode(`INST_ADDI, `I);
        check_immediate(32'hFFFFFFFC);
        check_control(
            `MEM_WORD, 0, 0, 0, 1,
            0, 1, 2'b00, 2'b00, 3'b000, `ALU_ADD
        );

        // LW x5, 8(x2)
        instruction = 32'h00812283;
        #1;
        check_decode(`INST_LW, `I);
        check_immediate(32'h00000008);
        check_control(
            `MEM_WORD, 0, 1, 0, 1,
            0, 1, 2'b01, 2'b00, 3'b000, `ALU_ADD
        );

        // SW x3, 12(x2)
        instruction = 32'h00312623;
        #1;
        check_decode(`INST_SW, `S);
        check_immediate(32'h0000000C);
        check_control(
            `MEM_WORD, 0, 0, 1, 0,
            0, 1, 2'b00, 2'b00, 3'b000, `ALU_ADD
        );

        // BEQ x1, x2, 16
        instruction = 32'h00208863;
        #1;
        check_decode(`INST_BEQ, `B);
        check_immediate(32'h00000010);
        check_control(
            `MEM_WORD, 0, 0, 0, 0,
            0, 0, 2'b00, 2'b01, `BEQ, `ALU_ADD
        );

        // LUI x4, 0x12345
        instruction = 32'h12345237;
        #1;
        check_decode(`INST_LUI, `U);
        check_immediate(32'h12345000);
        check_control(
            `MEM_WORD, 0, 0, 0, 1,
            0, 0, 2'b11, 2'b00, 3'b000, `ALU_ADD
        );

        // JAL x1, 16
        instruction = 32'h010000EF;
        #1;
        check_decode(`INST_JAL, `J);
        check_immediate(32'h00000010);
        check_control(
            `MEM_WORD, 0, 0, 0, 1,
            0, 0, 2'b10, 2'b11, 3'b000, `ALU_ADD
        );

        if (errors == 0)
            $display("ID stage integration test PASSED.");
        else
            $display("ID stage integration test FAILED: %0d errors.", errors);

        $finish;
    end

endmodule