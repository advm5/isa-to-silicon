module itype_tb;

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

    // I-type operands
    uut.regfile_unit.registers[1] = 32'h0000000F;
    uut.regfile_unit.registers[3] = 32'h80000000;

    // Immediate ALU operations
    write_instr(32'd256,
        make_i(12'hFFD, 5'd1, 3'b000, 5'd5));

    write_instr(32'd260,
        make_i(12'hFFF, 5'd3, 3'b010, 5'd6));

    write_instr(32'd264,
        make_i(12'hFFF, 5'd3, 3'b011, 5'd7));

    write_instr(32'd268,
        make_i(12'h006, 5'd1, 3'b111, 5'd8));

    write_instr(32'd272,
        make_i(12'h030, 5'd1, 3'b110, 5'd9));

    write_instr(32'd276,
        make_i(12'h0FF, 5'd1, 3'b100, 5'd10));

    // Immediate shifts
    write_instr(32'd280,
        make_i(12'h003, 5'd1, 3'b001, 5'd11));

    write_instr(32'd284,
        make_i(12'h003, 5'd1, 3'b101, 5'd12));

    write_instr(32'd288,
        make_i(12'h403, 5'd3, 3'b101, 5'd13));


    uut.pc = 32'd256;

    @(posedge clk);
    #1;
    check_reg(5, 32'h0000000C);

    @(posedge clk);
    #1;
    check_reg(6, 32'h00000001);

    @(posedge clk);
    #1;
    check_reg(7, 32'h00000001);

    @(posedge clk);
    #1;
    check_reg(8, 32'h00000006);

    @(posedge clk);
    #1;
    check_reg(9, 32'h0000003F);

    @(posedge clk);
    #1;
    check_reg(10, 32'h000000F0);

    @(posedge clk);
    #1;
    check_reg(11, 32'h00000078);

    @(posedge clk);
    #1;
    check_reg(12, 32'h00000001);

    @(posedge clk);
    #1;
    check_reg(13, 32'hF0000000);

    @(posedge clk);
    #1;

    // ADDI x0, x0, 123
    write_instr(32'd292,
        make_i(12'd123, 5'd0, 3'b000, 5'd0));

    // ADDI x16, x0, 5
    write_instr(32'd296,
        make_i(12'd5, 5'd0, 3'b000, 5'd16));

    uut.pc = 32'd292;

    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    check_reg(16, 32'd5);   
    $display("I-TYPE TEST COMPLETE");
    $finish;
end

endmodule