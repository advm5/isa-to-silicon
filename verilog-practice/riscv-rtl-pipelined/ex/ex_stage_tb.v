`include "instr_defs.vh"
`include "alu_defs.vh"
`include "branch_defs.vh"

module ex_stage_tb;

    reg [31:0] rs1_data, rs2_data, immediate, pc;
    reg alu_a_sel, alu_b_sel;
    reg [3:0] alu_cntrl;

    wire [31:0] alu_result;
    integer errors = 0;

    ex_stage uut (
        .rs1_data(rs1_data),
        .rs2_data(rs2_data),
        .immediate(immediate),
        .pc(pc),
        .alu_a_sel(alu_a_sel),
        .alu_b_sel(alu_b_sel),
        .alu_cntrl(alu_cntrl),
        .alu_result(alu_result)
    );

    task check_result;
        input [31:0] expected;
        begin
            #1;
            if (alu_result !== expected) begin
                $display("FAIL: expected %h, got %h",
                         expected, alu_result);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        rs1_data = 32'd10;
        rs2_data = 32'd5;
        immediate = 32'd20;
        pc = 32'd100;

        // rs1 + rs2
        alu_a_sel = 0;
        alu_b_sel = 0;
        alu_cntrl = `ALU_ADD;
        check_result(32'd15);

        // rs1 + immediate
        alu_a_sel = 0;
        alu_b_sel = 1;
        alu_cntrl = `ALU_ADD;
        check_result(32'd30);

        // PC + immediate
        alu_a_sel = 1;
        alu_b_sel = 1;
        alu_cntrl = `ALU_ADD;
        check_result(32'd120);

        // rs1 XOR rs2
        alu_a_sel = 0;
        alu_b_sel = 0;
        alu_cntrl = `ALU_XOR;
        check_result(32'd15);

        if (errors == 0)
            $display("EX stage integration test PASSED.");
        else
            $display("EX stage integration test FAILED: %0d errors", errors);

        $finish;
    end

endmodule