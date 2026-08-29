`include "branch_defs.vh"

module branch_compare_tb;

    reg [31:0] a;
    reg [31:0] b;
    reg [2:0] comp_type;
    wire branch_taken;

    branch_compare uut (
        .reg_data1(a),
        .reg_data2(b),
        .comp_type(comp_type),
        .branch_taken(branch_taken)
    );

task test_branch_compare;

    input [31:0] test_a;
    input [31:0] test_b;
    input [2:0] test_type;
    input expected;

    begin
        
            a = test_a;
            b = test_b;
            comp_type = test_type;

            #10;

            if (branch_taken === expected)
                $display("PASS");
            else begin
                $display("FAIL");
                $error();
            end

    end
endtask

initial begin

    $dumpfile("branch.vcd");
    $dumpvars(0, branch_compare_tb);


    test_branch_compare(
        32'h0000000A,
        32'd10,
        `BEQ,
        1'b1
    );

    test_branch_compare(
        32'h0000000A,
        32'd20,
        `BEQ,
        1'b0
    );

    test_branch_compare(
        32'h0000000A,
        32'd10,
        `BNE,
        1'b0
    );

    test_branch_compare(
        32'h0000000A,
        32'd20,
        `BNE,
        1'b1
    );

    test_branch_compare(
        32'h0000000A,
        32'd20,
        `BLT,
        1'b1
    );

    test_branch_compare(
        32'h00000014,
        32'd10,
        `BLT,
        1'b0
    );

    test_branch_compare(
        32'h0000000A,
        32'd20,
        `BGE,
        1'b0
    );

    test_branch_compare(
        32'h00000014,
        32'd10,
        `BGE,
        1'b1
    );

    test_branch_compare(
        32'hFFFFFFF6,
        32'd05,
        `BLT,
        1'b1
    );

    test_branch_compare(
        32'h00000005,
        32'hFFFFFFF6,
        `BEQ,
        1'b0
    );

    test_branch_compare(
        32'hFFFFFFF6,
        32'd05,
        `BGE,
        1'b0
    );

    test_branch_compare(
        32'h00000005,
        32'hFFFFFFF6,
        `BGE,
        1'b1
    );

    test_branch_compare(
        32'd10,
        32'd20,
        `BLTU,
        1'b1
    );

    test_branch_compare(
        32'd20,
        32'd10,
        `BLTU,
        1'b0
    );

    test_branch_compare(
        32'd10,
        32'd20,
        `BGEU,
        1'b0
    );

    test_branch_compare(
        32'd20,
        32'd10,
        `BGEU,
        1'b1
    );

    test_branch_compare(
        32'hFFFFFFFF,
        32'h00000001,
        `BLT,
        1'b1
    );

    test_branch_compare(
        32'hFFFFFFFF,
        32'h00000001,
        `BLTU,
        1'b0
    );

    test_branch_compare(
        32'hFFFFFFFF,
        32'h00000001,
        `BGE,
        1'b0
    );

    test_branch_compare(
        32'hFFFFFFFF,
        32'h00000001,
        `BGEU,
        1'b1
    );

    test_branch_compare(
        32'd0,
        32'd0,
        `BEQ,
        1'b1
    );

    test_branch_compare(
        32'd0,
        32'd0,
        `BNE,
        1'b0
    );

    $finish;
end
endmodule