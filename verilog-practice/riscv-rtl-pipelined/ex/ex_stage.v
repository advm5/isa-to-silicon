module ex_stage (
    input [31:0] rs1_data,
    input [31:0] rs2_data,
    input [31:0] immediate,
    input [31:0] pc,

    input alu_a_sel,
    input alu_b_sel,
    input [3:0] alu_cntrl,

    input [31:0] ex_mem_alu_result,
    input [31:0] mem_wb_writeback_data,

    input [1:0] forward_ex_a,
    input [1:0] forward_ex_b,

    output [31:0] alu_result,
    output [31:0] rs2_forwarded_ex
);

wire [31:0] alu_a, alu_b;

assign rs2_forwarded_ex = rs2_forwarded;
assign alu_a = alu_a_sel ? pc        : rs1_forwarded;
assign alu_b = alu_b_sel ? immediate  : rs2_forwarded;

alu alu_unit (
    .a(alu_a),
    .b(alu_b),
    .alu_cntrl(alu_cntrl),
    .result(alu_result)
);

reg [31:0] rs1_forwarded;
reg [31:0] rs2_forwarded;

    always @(*) begin

        case (forward_ex_a)
            2'b00: rs1_forwarded = rs1_data;
            2'b01: rs1_forwarded = ex_mem_alu_result;
            2'b10: rs1_forwarded = mem_wb_writeback_data;
            default: rs1_forwarded = rs1_data;
        endcase

        case (forward_ex_b)
            2'b00: rs2_forwarded = rs2_data;
            2'b01: rs2_forwarded = ex_mem_alu_result;
            2'b10: rs2_forwarded = mem_wb_writeback_data;
            default: rs2_forwarded = rs2_data;
        endcase

    end

endmodule