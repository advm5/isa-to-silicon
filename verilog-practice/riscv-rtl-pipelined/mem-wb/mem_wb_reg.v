module mem_wb_reg(
    input clk,
    input reset,
    input enable,

    input [31:0] mem_read_data_in,
    input [31:0] alu_result_in,
    input [31:0] pc_plus_4_in,
    input [31:0] immediate_in,
    input [4:0] rd_in,

    input reg_write_in,
    input [1:0] write_back_sel_in,

    
    output reg [31:0] mem_read_data_out,
    output reg [31:0] alu_result_out,
    output reg [31:0] pc_plus_4_out,
    output reg [31:0] immediate_out,
    output reg [4:0] rd_out,

    output reg reg_write_out,
    output reg [1:0] write_back_sel_out
);

always @(posedge clk) begin
        if (reset) begin
            mem_read_data_out  <= 32'b0;
            pc_plus_4_out      <= 32'b0;
            alu_result_out     <= 32'b0;
            immediate_out      <= 32'b0;
            rd_out             <= 5'b0;

            reg_write_out      <= 1'b0;
            write_back_sel_out <= 2'b0;
        end
        else if (enable) begin
            mem_read_data_out  <= mem_read_data_in;
            pc_plus_4_out      <= pc_plus_4_in;
            alu_result_out     <= alu_result_in;
            immediate_out      <= immediate_in;
            rd_out             <= rd_in;

            reg_write_out      <= reg_write_in;
            write_back_sel_out <= write_back_sel_in;
        end
    end

endmodule