module instruction_memory(
    input [31:0] address,
    output [31:0] instruction
);

    reg [31:0] memory [0:1023];

    assign instruction = memory[address[11:2]];

endmodule