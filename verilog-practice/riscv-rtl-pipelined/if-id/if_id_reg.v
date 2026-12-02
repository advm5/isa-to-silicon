module if_id_reg(
    input clk,
    input reset,
    input enable,
    input flush,

    input [31:0] pc_in,
    input [31:0] pc_plus_4_in,
    input [31:0] instruction_in,

    output reg [31:0] pc_out,
    output reg [31:0] pc_plus_4_out,
    output reg [31:0] instruction_out
);

    parameter NOP = 32'h00000013;

    always @(posedge clk) begin
        if (reset) begin
            pc_out          <= 32'b0;
            pc_plus_4_out   <= 32'b0;
            instruction_out <= NOP;
        end
        else if (flush) begin
            instruction_out <= NOP;
            pc_out          <= 32'b0;
            pc_plus_4_out   <= 32'b0;
        end
        else if (enable) begin
            pc_out          <= pc_in;
            pc_plus_4_out   <= pc_plus_4_in;
            instruction_out <= instruction_in;
        end
    end

endmodule