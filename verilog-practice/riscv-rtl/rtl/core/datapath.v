module datapath(
    input clk,
    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,
    input [3:0] alu_cntrl,
    input write_en,
    output [31:0] alu_result
);

wire [31:0] read_data1;
wire [31:0] read_data2;

regfile regfile_unit(
    .clk(clk),
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),
    .write_data(alu_result),
    .write_en(write_en),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

alu alu_unit(
    .a(read_data1),
    .b(read_data2),
    .alu_cntrl(alu_cntrl),
    .result(alu_result)
);

endmodule