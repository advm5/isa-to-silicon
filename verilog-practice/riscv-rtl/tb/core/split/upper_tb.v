module upper_tb;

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

    uut.pc = 32'd100;

    uut.regfile_unit.registers[5] = 32'd0;
    uut.regfile_unit.registers[6] = 32'd0;

    // LUI x5, 0x12345
    write_instr(32'd100, 32'h123452B7);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[5] !== 32'h12345000)
        $display("FAIL: LUI | x5 = %h | expected 12345000",
                 uut.regfile_unit.registers[5]);
    else
        $display("PASS: LUI | x5 = %h",
                 uut.regfile_unit.registers[5]);

    // AUIPC x6, 0x00010
    uut.pc = 32'd200;

    write_instr(32'd200, 32'h00010317);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[6] !== 32'h000100C8)
        $display("FAIL: AUIPC | x6 = %h | expected 000100c8",
                 uut.regfile_unit.registers[6]);
    else
        $display("PASS: AUIPC | x6 = %h",
                 uut.regfile_unit.registers[6]);

    // AUIPC with zero immediate should produce the current PC.
    uut.pc = 32'd300;

    write_instr(32'd300, 32'h00000317);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[6] !== 32'd300)
        $display("FAIL: AUIPC zero immediate | x6 = %h | expected 0000012c",
                 uut.regfile_unit.registers[6]);
    else
        $display("PASS: AUIPC zero immediate | x6 = %h",
                 uut.regfile_unit.registers[6]);

    $display("UPPER INSTRUCTION TESTS COMPLETE");
    $finish;
end

endmodule