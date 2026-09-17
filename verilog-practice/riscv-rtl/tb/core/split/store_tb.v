module store_tb;

reg clk;
reg reset;
wire [31:0] alu_result;

datapath uut(
    .clk(clk),
    .reset(reset),
    .alu_result(alu_result)
);

`include "tb_common.vh"

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    reset = 1'b0;

    // Start execution at instruction 0.
    uut.pc = 32'd0;

    // Base address for store tests.
    uut.regfile_unit.registers[1] = 32'd32;

    // Data to be stored.
    uut.regfile_unit.registers[2] = 32'h12345678;

    // SW x2, 0(x1)
    write_instr(32'd0, 32'h0020A023);

    // SB x2, 4(x1)
    write_instr(32'd4, 32'h00208223);

    // SH x2, 8(x1)
    write_instr(32'd8, 32'h00209423);


    // SW

    @(posedge clk);
    #1;

    if (uut.data_memory_unit.memory[32] === 8'h78 &&
        uut.data_memory_unit.memory[33] === 8'h56 &&
        uut.data_memory_unit.memory[34] === 8'h34 &&
        uut.data_memory_unit.memory[35] === 8'h12)
        $display("PASS: SW");
    else begin
        $display("FAIL: SW");
        $display("Expected: 12 34 56 78");
        $display("Got:      %h %h %h %h",
                 uut.data_memory_unit.memory[35],
                 uut.data_memory_unit.memory[34],
                 uut.data_memory_unit.memory[33],
                 uut.data_memory_unit.memory[32]);
    end


    // SB

    @(posedge clk);
    #1;

    if (uut.data_memory_unit.memory[36] === 8'h78)
        $display("PASS: SB");
    else
        $display("FAIL: SB | memory[36] = %h",
                 uut.data_memory_unit.memory[36]);


    // SH

    @(posedge clk);
    #1;

    if (uut.data_memory_unit.memory[40] === 8'h78 &&
        uut.data_memory_unit.memory[41] === 8'h56)
        $display("PASS: SH");
    else begin
        $display("FAIL: SH");
        $display("Expected: memory[40]=78, memory[41]=56");
        $display("Got: memory[40]=%h, memory[41]=%h",
                 uut.data_memory_unit.memory[40],
                 uut.data_memory_unit.memory[41]);
    end


    $display("STORE TEST COMPLETE");
    $finish;
end

endmodule