`include "alu_defs.vh"

module alu_tb;

    reg [31:0] a;
    reg [31:0] b;
    reg [3:0]  alu_cntrl;
    wire [31:0] result;

    alu uut (
        .a(a),
        .b(b),
        .alu_cntrl(alu_cntrl),
        .result(result)
    );

task test_alu;

    input [31:0] test_a;
    input [31:0] test_b;
    input [3:0] test_cntrl;
    input [31:0] expected;

    begin
        
            a = test_a;
            b = test_b;
            alu_cntrl = test_cntrl;

            #10;

            assert (result === expected)
                $display("PASS");
            else begin
                $display("FAIL");
                $error();
            end

    end
endtask

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    test_alu(1, 2, `ALU_ADD, 3);
    test_alu(10, 5, `ALU_SUB, 5);

    test_alu(
        32'hFF00FF00,
        32'h0F0F0F0F,
        `ALU_AND,
        32'h0F000F00
    );

    test_alu(
        32'hFF00FF00,
        32'h0F0F0F0F,
        `ALU_OR,
        32'hFF0FFF0F
    );

    test_alu(
        32'hFF00FF00,
        32'h0F0F0F0F,
        `ALU_XOR,
        32'hF00FF00F
    );

    test_alu(
        32'hFFFFFFFF,
        32'd1,
        `ALU_SLT,
        32'd1
    );

    test_alu(
        32'hFFFFFFFF,
        32'd1,
        `ALU_SLTU,
        32'd0
    );

    test_alu(
        32'hFF00FF00,
        32'd2,
        `ALU_SLL,
        32'hFC03FC00
    );

    test_alu(
        32'hFF00FF00,
        32'd2,
        `ALU_SRL,
        32'h3FC03FC0
    );

    test_alu(
        32'hFF00FF00,
        32'd2,
        `ALU_SRA,
        32'hFFC03FC0
    );

    // Edge Cases

    test_alu(
        32'hFFFFFFFF,
        32'h00000001,
        `ALU_ADD,
        32'h00000000
    );

    test_alu(
        32'h7FFFFFFF,
        32'h00000001,
        `ALU_ADD,
        32'h80000000
    );

    test_alu(
        32'h00000000,
        32'h00000001,
        `ALU_SUB,
        32'hFFFFFFFF
    );

    test_alu(
        32'h80000000,
        32'h00000001,
        `ALU_SUB,
        32'h7FFFFFFF
    );

    test_alu(
        32'hAAAAAAAA,
        32'h55555555,
        `ALU_AND,
        32'h00000000
    );

    test_alu(
        32'hAAAAAAAA,
        32'h55555555,
        `ALU_OR,
        32'hFFFFFFFF
    );

    test_alu(
        32'hAAAAAAAA,
        32'h55555555,
        `ALU_XOR,
        32'hFFFFFFFF
    );

    test_alu(
        32'h12345678,
        32'd0,
        `ALU_SLL,
        32'h12345678
    );

    test_alu(
        32'h00000001,
        32'd31,
        `ALU_SLL,
        32'h80000000
    );

    test_alu(
        32'h00000001,
        32'd32,
        `ALU_SLL,
        32'h00000001
    );

    test_alu(
        32'h80000000,
        32'd1,
        `ALU_SRA,
        32'hC0000000
    );

    test_alu(
        32'hFFFFFFFF,
        32'd4,
        `ALU_SRA,
        32'hFFFFFFFF
    );

    test_alu(
        32'hFFFFFFFF,
        32'h00000001,
        `ALU_SLT,
        32'h00000001
    );

    test_alu(
        32'hFFFFFFFF,
        32'h00000001,
        `ALU_SLTU,
        32'h00000000
    );

    $finish;
end
endmodule