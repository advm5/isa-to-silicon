module ex_stage (
    input [31:0] rs1_data,
    input [31:0] rs2_data,
    input [31:0] immediate,
    input [31:0] pc,

    input alu_a_sel,
    input alu_b_sel,
    input [3:0] alu_cntrl,

    output [31:0] alu_result
);

wire [31:0] alu_a, alu_b;

assign alu_a = alu_a_sel ? pc        : rs1_data;
assign alu_b = alu_b_sel ? immediate  : rs2_data;

alu alu_unit (
    .a(alu_a),
    .b(alu_b),
    .alu_cntrl(alu_cntrl),
    .result(alu_result)
);

endmodule