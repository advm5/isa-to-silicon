task test_alu;

    input [31:0] test_a;
    inout [31:0] test_b;
    input [3:0] test_cntrl;
    input [31:0] expected;

    begin
        
            a = test_a;
            b = test_b;
            alu_cntrl = test_cntrl;

            #10;

            if (result === expected)
                $display("PASS");
            else
                $display("FAIL");

    end
endtask

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    test_alu(1, 2, AL);
    test_alu(10, 5, ALU_SUB, 5);

    test_alu(
        32'hFF00FF00,
        32'h0F0F0F0F,
        ALU_AND,
        32'h0F000F00
    );

    test_alu(
        32'hFF00FF00,
        32'h0F0F0F0F,
        ALU_OR,
        32'hFF0FFF0F
    );

    test_alu(
        32'hFF00FF00,
        32'h0F0F0F0F,
        ALU_XOR,
        32'hF00FF00F
    );

    test_alu(
        32'hFFFFFFF,
        32'd1,
        ALU_SLT,
        32'd1
    );

    test_alu(
        32'hFFFFFFFF,
        32'd1,
        ALU_SLTU,
        32'd0
    );

    test_alu(
        32'hFF00FF00,
        32'd2,
        ALU_SLL,
        32'hFC03FC00
    );

    test_alu(
        32'hFF00FF00,
        32'd2,
        ALU_SRL,
        32'h3FC03FC0
    );

    test_alu(
        32'hFF00FF00,
        32'd2,
        ALU_SRA,
        32'hFFC03FC0
    );