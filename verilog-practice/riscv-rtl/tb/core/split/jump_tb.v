module jump_tb;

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

    uut.pc = 32'd160;

    uut.regfile_unit.registers[10] = 32'd0;
    uut.regfile_unit.registers[11] = 32'd0;
    uut.regfile_unit.registers[12] = 32'd0;
    uut.regfile_unit.registers[13] = 32'd0;

    // JAL x10, +12
    write_instr(32'd160, make_jal(21'd12, 5'd10));

    // These instructions should be skipped.
    write_instr(32'd164, make_i(12'd999, 5'd10, 3'b000, 5'd11));
    write_instr(32'd168, make_i(12'd888, 5'd10, 3'b000, 5'd12));

    // JAL target
    write_instr(32'd172, make_i(12'd777, 5'd0, 3'b000, 5'd13));

    @(posedge clk);
    #1;

    if (uut.pc !== 32'd172)
        $display("FAIL: JAL target | PC = %h | expected 000000ac",
                 uut.pc);
    else
        $display("PASS: JAL target");

    if (uut.regfile_unit.registers[10] !== 32'd164)
        $display("FAIL: JAL link | x10 = %h | expected 000000a4",
                 uut.regfile_unit.registers[10]);
    else
        $display("PASS: x10 = %h",
                 uut.regfile_unit.registers[10]);

    if (uut.regfile_unit.registers[11] !== 32'd0)
        $display("FAIL: JAL skipped x11 | got %h",
                 uut.regfile_unit.registers[11]);
    else
        $display("PASS: JAL skipped x11");

    if (uut.regfile_unit.registers[12] !== 32'd0)
        $display("FAIL: JAL skipped x12 | got %h",
                 uut.regfile_unit.registers[12]);
    else
        $display("PASS: JAL skipped x12");

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[13] !== 32'd777)
        $display("FAIL: JAL target instruction | x13 = %h | expected 00000309",
                 uut.regfile_unit.registers[13]);
    else
        $display("PASS: x13 = %h",
                 uut.regfile_unit.registers[13]);

    // JALR target
    write_instr(32'h100, make_i(12'd1234, 5'd0, 3'b000, 5'd6));

    uut.regfile_unit.registers[1] = 32'h00000101;
    uut.regfile_unit.registers[7] = 32'd0;

    // JALR x5, 0(x1)
    write_instr(32'd320, make_jalr(12'd0, 5'd1, 5'd5));

    // This instruction should be skipped.
    write_instr(32'd324, make_i(12'd999, 5'd0, 3'b000, 5'd7));

    uut.pc = 32'd320;

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[5] !== 32'd324)
        $display("FAIL: JALR link | x5 = %h | expected 00000144",
                 uut.regfile_unit.registers[5]);
    else
        $display("PASS: x5 = %h",
                 uut.regfile_unit.registers[5]);

    if (uut.pc !== 32'h00000100)
        $display("FAIL: JALR bit-0 clearing / target | PC = %h | expected 00000100",
                 uut.pc);
    else
        $display("PASS: JALR bit-0 clearing / target");

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[6] !== 32'd1234)
        $display("FAIL: JALR target instruction | x6 = %h | expected 000004d2",
                 uut.regfile_unit.registers[6]);
    else
        $display("PASS: x6 = %h",
                 uut.regfile_unit.registers[6]);

    if (uut.regfile_unit.registers[7] !== 32'd0)
        $display("FAIL: JALR skipped x7 | got %h",
                 uut.regfile_unit.registers[7]);
    else
        $display("PASS: JALR skipped x7");

    // JALR x8, -32(x2)
    uut.regfile_unit.registers[2] = 32'h00000120;

    write_instr(32'd328, make_jalr(12'hFE0, 5'd2, 5'd8));

    uut.pc = 32'd328;

    @(posedge clk);
    #1;

    if (uut.pc !== 32'h00000100)
        $display("FAIL: JALR signed immediate | PC = %h | expected 00000100",
                 uut.pc);
    else
        $display("PASS: JALR signed immediate");

    if (uut.regfile_unit.registers[8] !== 32'd332)
        $display("FAIL: JALR link | x8 = %h | expected 0000014c",
                 uut.regfile_unit.registers[8]);
    else
        $display("PASS: x8 = %h",
                 uut.regfile_unit.registers[8]);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[6] !== 32'd1234)
        $display("FAIL: JALR target | x6 = %h | expected 000004d2",
                 uut.regfile_unit.registers[6]);
    else
        $display("PASS: x6 = %h",
                 uut.regfile_unit.registers[6]);

    $display("JUMP TESTS COMPLETE");
    $finish;
end

endmodule