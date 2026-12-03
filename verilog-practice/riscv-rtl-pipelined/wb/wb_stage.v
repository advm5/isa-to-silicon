module wb_stage(
    input [31:0] mem_read_data,
    input [31:0] alu_result,
    input [31:0] pc_plus_4,
    input [31:0] immediate,
    input [1:0] write_back_sel,

    output reg [31:0] write_back

);


    always@(*) begin
        case (write_back_sel)
            2'b00: write_back = alu_result;
            2'b01: write_back = mem_read_data;
            2'b10: write_back = pc_plus_4;
            2'b11: write_back = immediate;
            default: write_back = 32'b0;
        endcase
    end

endmodule