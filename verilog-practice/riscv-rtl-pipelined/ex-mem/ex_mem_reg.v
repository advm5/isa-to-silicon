module ex_mem_reg (
    input clk,
    input reset,
    input enable,

    input [31:0] pc_plus_4_in,
    input [31:0] alu_result_in,
    input [31:0] rs2_data_in,
    input [31:0] immediate_in,
    input [4:0] rd_in,

    input [1:0] mem_size_in,
    input mem_unsigned_in,
    input mem_read_in,
    input mem_write_in,
    input reg_write_in,
    input [1:0] write_back_sel_in,

    output reg [31:0] pc_plus_4_out,
    output reg [31:0] alu_result_out,
    output reg [31:0] rs2_data_out,
    output reg [31:0] immediate_out,
    output reg [4:0] rd_out,

    output reg [1:0] mem_size_out,
    output reg mem_unsigned_out,
    output reg mem_read_out,
    output reg mem_write_out,
    output reg reg_write_out,
    output reg [1:0] write_back_sel_out
);

    always @(posedge clk) begin
        if (reset) begin
            pc_plus_4_out      <= 32'b0;
            alu_result_out     <= 32'b0;
            rs2_data_out       <= 32'b0;
            immediate_out      <= 32'b0;
            rd_out             <= 5'b0;

            mem_size_out       <= 2'b0;
            mem_unsigned_out   <= 1'b0;
            mem_read_out       <= 1'b0;
            mem_write_out      <= 1'b0;
            reg_write_out      <= 1'b0;
            write_back_sel_out <= 2'b0;
        end
        else if (enable) begin
            pc_plus_4_out      <= pc_plus_4_in;
            alu_result_out     <= alu_result_in;
            rs2_data_out       <= rs2_data_in;
            immediate_out      <= immediate_in;
            rd_out             <= rd_in;

            mem_size_out       <= mem_size_in;
            mem_unsigned_out   <= mem_unsigned_in;
            mem_read_out       <= mem_read_in;
            mem_write_out      <= mem_write_in;
            reg_write_out      <= reg_write_in;
            write_back_sel_out <= write_back_sel_in;
        end
    end

endmodule