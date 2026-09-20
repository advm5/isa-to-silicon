module fence_tb;

    reg clk;
    reg reset;

    wire [31:0] alu_result;

    datapath uut(
        .clk(clk),
        .reset(reset),
        .alu_result(alu_result)
    );

    `include "tb_common.vh"

initial begin
    clk = 0;
    reset = 1;

    #1;
    uut.regfile_unit.registers[1] = 32'd123;

    // FENCE RW,RW
    write_instr(32'd0, 32'h0330000F);

    @(posedge clk);
    #1;
    reset = 0;

    // Execute FENCE
    @(posedge clk);
    #1;

    check_reg(5'd1, 32'd123);

    if (uut.pc !== 32'd4)
        $display("FAIL: FENCE expected PC = 4, got %h", uut.pc);
    else
        $display("PASS: FENCE advanced PC to 4");

    $finish;
end
    always #5 clk = ~clk;

endmodule