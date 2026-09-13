`include "instr_defs.vh"

module data_memory(
    input clk,
    input [31:0] address,
    input [31:0] write_data,
    input mem_read,
    input mem_write,
    input [1:0] mem_size,
    input mem_unsigned,
    output reg [31:0] read_data
);

    // 4 KiB byte-addressable memory
    reg [7:0] memory [0:4095];

    // Combinational read
    always @(*) begin
        read_data = 32'b0;

        if (mem_read) begin
            case (mem_size)

                `MEM_BYTE: begin
                    if (mem_unsigned)
                        read_data = {24'b0, memory[address[11:0]]};
                    else
                        read_data = {{24{memory[address[11:0]][7]}},
                                     memory[address[11:0]]};
                end

                `MEM_HALF: begin
                    if (mem_unsigned)
                        read_data = {16'b0,
                                     memory[address[11:0] + 12'd1],
                                     memory[address[11:0]]};
                    else
                        read_data = {{16{memory[address[11:0] + 12'd1][7]}},
                                     memory[address[11:0] + 12'd1],
                                     memory[address[11:0]]};
                end

                `MEM_WORD: begin
                    read_data = {
                        memory[address[11:0] + 12'd3],
                        memory[address[11:0] + 12'd2],
                        memory[address[11:0] + 12'd1],
                        memory[address[11:0]]
                    };
                end

                default:
                    read_data = 32'b0;

            endcase
        end
    end

    // Synchronous write
    always @(posedge clk) begin
        if (mem_write) begin
            case (mem_size)

                `MEM_BYTE: begin
                    memory[address[11:0]] <= write_data[7:0];
                end

                `MEM_HALF: begin
                    memory[address[11:0]]     <= write_data[7:0];
                    memory[address[11:0] + 12'd1] <= write_data[15:8];
                end

                `MEM_WORD: begin
                    memory[address[11:0]]     <= write_data[7:0];
                    memory[address[11:0] + 12'd1] <= write_data[15:8];
                    memory[address[11:0] + 12'd2] <= write_data[23:16];
                    memory[address[11:0] + 12'd3] <= write_data[31:24];
                end

                default: begin
                end

            endcase
        end
    end

endmodule