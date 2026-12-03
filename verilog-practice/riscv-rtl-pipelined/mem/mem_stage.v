module mem_stage (
    input clk,

    input [31:0] alu_result,
    input [31:0] rs2_data,
    input [31:0] pc_plus_4,
    input [31:0] immediate,
    input [4:0] rd,

    input [1:0] mem_size,
    input mem_unsigned,
    input mem_read,
    input mem_write,

    input reg_write,
    input [1:0] write_back_sel,

    output [31:0] mem_read_data,

    output [31:0] alu_result_out,
    output [31:0] pc_plus_4_out,
    output [31:0] immediate_out,
    output [4:0] rd_out,

    output reg_write_out,
    output [1:0] write_back_sel_out
);

    wire [31:0] mem_addr;

    data_memory data_memory_unit(
        .clk(clk),
        .address(mem_addr),
        .mem_size(mem_size),
        .mem_unsigned(mem_unsigned),
        .write_data(rs2_data),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .read_data(mem_read_data)
    );

    assign mem_addr = alu_result;

    assign alu_result_out = alu_result;
    assign pc_plus_4_out = pc_plus_4;
    assign immediate_out = immediate;
    assign rd_out = rd;
    assign reg_write_out = reg_write;
    assign write_back_sel_out = write_back_sel;
    
endmodule