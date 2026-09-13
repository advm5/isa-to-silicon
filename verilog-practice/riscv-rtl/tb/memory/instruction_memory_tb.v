module instruction_memory_tb;

reg [31:0] address;
wire [31:0] instruction;

instruction_memory uut(
    .address(address),
    .instruction(instruction)
);

initial begin

    $dumpfile("instruction_memory.vcd");
    $dumpvars(0, instruction_memory_tb);

    uut.memory[0] = 32'h006283B3;
    uut.memory[1] = 32'h00528393;
    uut.memory[2] = 32'h0062A433;

    address = 32'h00000000;
    #1;

    if (instruction === 32'h006283B3)
        $display("PASS");
    else
        $display("FAIL: address 0 | Got: %h", instruction);

    address = 32'h00000004;
    #1;

    if (instruction === 32'h00528393)
        $display("PASS");
    else
        $display("FAIL: address 4 | Got: %h", instruction);

    address = 32'h00000008;
    #1;

    if (instruction === 32'h0062A433)
        $display("PASS");
    else
        $display("FAIL: address 8 | Got: %h", instruction);

    $finish;

end

endmodule