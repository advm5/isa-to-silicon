module end_to_end_tb;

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
    forever #5 clk = ~clk;
end

initial begin
    reset = 1'b0;

    uut.regfile_unit.registers[1] = 32'd0;
    uut.regfile_unit.registers[2] = 32'd0;
    uut.regfile_unit.registers[3] = 32'd0;
    uut.regfile_unit.registers[4] = 32'd0;
    uut.regfile_unit.registers[5] = 32'd0;
    uut.regfile_unit.registers[6] = 32'd0;
    uut.regfile_unit.registers[7] = 32'd0;
    uut.regfile_unit.registers[8] = 32'd0;

    // ADDI x1, x0, 16
    write_instr(32'd360,
                 make_i(12'd16, 5'd0, 3'b000, 5'd1));

    // ADDI x2, x0, 5
    write_instr(32'd364,
                 make_i(12'd5, 5'd0, 3'b000, 5'd2));

    // ADD x3, x1, x2
    write_instr(32'd368,
                 make_r(7'b0000000, 5'd2, 5'd1, 3'b000, 5'd3));

    // SW x3, 0(x1)
    write_instr(32'd372, 32'h0030A023);

    // LW x4, 0(x1)
    write_instr(32'd376, 32'h0000A203);

    // BEQ x3, x4, +8
    write_instr(32'd380, 32'h00418463);

    // This instruction should be skipped.
    // ADDI x5, x0, 999
    write_instr(32'd384,
                 make_i(12'd999, 5'd0, 3'b000, 5'd5));

    // ADDI x5, x0, 123
    write_instr(32'd388,
                 make_i(12'd123, 5'd0, 3'b000, 5'd5));

    // JAL x6, +8
    write_instr(32'd392, make_jal(21'd8, 5'd6));

    // This instruction should be skipped.
    // ADDI x7, x0, 999
    write_instr(32'd396,
                 make_i(12'd999, 5'd0, 3'b000, 5'd7));

    // ADDI x8, x0, 888
    write_instr(32'd400,
                 make_i(12'd888, 5'd0, 3'b000, 5'd8));

    uut.pc = 32'd360;

    @(posedge clk);
    #1;
    check_reg(1, 32'd16);

    @(posedge clk);
    #1;
    check_reg(2, 32'd5);

    @(posedge clk);
    #1;
    check_reg(3, 32'd21);

    @(posedge clk);
    #1;

    if (uut.data_memory_unit.memory[16] !== 8'h15 ||
        uut.data_memory_unit.memory[17] !== 8'h00 ||
        uut.data_memory_unit.memory[18] !== 8'h00 ||
        uut.data_memory_unit.memory[19] !== 8'h00)
        $display("FAIL: Mixed test SW");
    else
        $display("PASS: Mixed test SW");

    @(posedge clk);
    #1;
    check_reg(4, 32'd21);

    @(posedge clk);
    #1;

    if (uut.pc !== 32'd388)
        $display("FAIL: Mixed test BEQ target | PC = %d | expected 388",
                 uut.pc);
    else
        $display("PASS: Mixed test BEQ");

    @(posedge clk);
    #1;
    check_reg(5, 32'd123);

    @(posedge clk);
    #1;

    if (uut.pc !== 32'd400)
        $display("FAIL: Mixed test JAL target | PC = %d | expected 400",
                 uut.pc);
    else
        $display("PASS: Mixed test JAL target");

    check_reg(6, 32'd396);

    @(posedge clk);
    #1;
    check_reg(8, 32'd888);

    // x7 must remain zero because its instruction was skipped.
    check_reg(7, 32'd0);

    check_reg(1, 32'd16);
    check_reg(2, 32'd5);
    check_reg(3, 32'd21);
    check_reg(4, 32'd21);
    check_reg(5, 32'd123);
    check_reg(6, 32'd396);
    check_reg(7, 32'd0);
    check_reg(8, 32'd888);

    $display("MIXED TEST COMPLETE");
    $finish;
end

endmodule