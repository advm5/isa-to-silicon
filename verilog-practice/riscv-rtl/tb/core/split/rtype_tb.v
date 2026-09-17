module rtype_tb;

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

    // R-type operands
    uut.pc = 32'd200;
    uut.regfile_unit.registers[1] = 32'h0000000F;
    uut.regfile_unit.registers[2] = 32'h00000003;
    uut.regfile_unit.registers[3] = 32'h80000000;
    uut.regfile_unit.registers[4] = 32'hFFFFFFFF;

    // Arithmetic and logical operations
    write_instr(32'd200,
        make_r(7'b0000000, 5'd2, 5'd1, 3'b000, 5'd5));

    write_instr(32'd204,
        make_r(7'b0100000, 5'd2, 5'd1, 3'b000, 5'd6));

    write_instr(32'd208,
        make_r(7'b0000000, 5'd2, 5'd1, 3'b111, 5'd7));

    write_instr(32'd212,
        make_r(7'b0000000, 5'd2, 5'd1, 3'b110, 5'd8));

    write_instr(32'd216,
        make_r(7'b0000000, 5'd2, 5'd1, 3'b100, 5'd9));

    // Shifts
    write_instr(32'd220,
        make_r(7'b0000000, 5'd2, 5'd1, 3'b001, 5'd10));

    write_instr(32'd224,
        make_r(7'b0000000, 5'd2, 5'd1, 3'b101, 5'd11));

    write_instr(32'd228,
        make_r(7'b0100000, 5'd2, 5'd3, 3'b101, 5'd12));

    // Comparisons
    write_instr(32'd232,
        make_r(7'b0000000, 5'd4, 5'd3, 3'b010, 5'd13));

    write_instr(32'd236,
        make_r(7'b0000000, 5'd4, 5'd3, 3'b011, 5'd14));

    uut.pc = 32'd200;

    @(posedge clk);
    #1;
    check_reg(5, 32'h00000012);

    @(posedge clk);
    #1;
    check_reg(6, 32'h0000000C);

    @(posedge clk);
    #1;
    check_reg(7, 32'h00000003);

    @(posedge clk);
    #1;
    check_reg(8, 32'h0000000F);

    @(posedge clk);
    #1;
    check_reg(9, 32'h0000000C);

    @(posedge clk);
    #1;
    check_reg(10, 32'h00000078);

    @(posedge clk);
    #1;
    check_reg(11, 32'h00000001);

    @(posedge clk);
    #1;
    check_reg(12, 32'hF0000000);

    @(posedge clk);
    #1;
    check_reg(13, 32'h00000001);

    @(posedge clk);
    #1;
    check_reg(14, 32'h00000001);

    // SLL uses rs2[4:0]
    uut.regfile_unit.registers[1] = 32'h00000001;
    uut.regfile_unit.registers[2] = 32'd32;

    write_instr(32'd240,
        make_r(7'b0000000, 5'd2, 5'd1, 3'b001, 5'd15));

    uut.pc = 32'd240;

    @(posedge clk);
    #1;
    check_reg(15, 32'h00000001);

    $display("R-TYPE TEST COMPLETE");
    $finish;
end

endmodule