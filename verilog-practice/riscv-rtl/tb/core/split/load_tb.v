module load_tb;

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

    // Test data used by the load instructions.
    // Memory is little-endian.
    uut.data_memory_unit.memory[0] = 8'h78;
    uut.data_memory_unit.memory[1] = 8'h56;
    uut.data_memory_unit.memory[2] = 8'h34;
    uut.data_memory_unit.memory[3] = 8'h12;

    // Base address for all loads.
    uut.regfile_unit.registers[1] = 32'd0;

    // LW  x3, 0(x1)
    write_instr(32'd0, 32'h0000A183);

    // LB  x4, 0(x1)
    write_instr(32'd4, 32'h00008203);

    // LBU x5, 0(x1)
    write_instr(32'd8, 32'h0000C283);

    // LH  x6, 0(x1)
    write_instr(32'd12, 32'h00009303);

    // LHU x7, 0(x1)
    write_instr(32'd16, 32'h0000D383);


    // LW
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[3] === 32'h12345678)
        $display("PASS: LW");
    else
        $display("FAIL: LW | x3 = %h",
                 uut.regfile_unit.registers[3]);


    // LB
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[4] === 32'h00000078)
        $display("PASS: LB");
    else
        $display("FAIL: LB | x4 = %h",
                 uut.regfile_unit.registers[4]);


    // LBU
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[5] === 32'h00000078)
        $display("PASS: LBU");
    else
        $display("FAIL: LBU | x5 = %h",
                 uut.regfile_unit.registers[5]);


    // LH
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[6] === 32'h00005678)
        $display("PASS: LH");
    else
        $display("FAIL: LH | x6 = %h",
                 uut.regfile_unit.registers[6]);


    // LHU
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[7] === 32'h00005678)
        $display("PASS: LHU");
    else
        $display("FAIL: LHU | x7 = %h",
                 uut.regfile_unit.registers[7]);


    // ------------------------------------------------------------
    // Signed / unsigned extension tests
    // ------------------------------------------------------------

    // Store test data directly into memory.
    // This keeps the TB focused on LOAD behavior.
    //
    // Byte 0 = 0x80
    // Byte 1 = 0x80
    // Therefore:
    //   halfword = 0x8080
    //   signed byte  -> 0xFFFFFF80
    //   unsigned byte -> 0x00000080
    //   signed halfword -> 0xFFFF8080
    //   unsigned halfword -> 0x00008080

    uut.data_memory_unit.memory[32] = 8'h80;
    uut.data_memory_unit.memory[33] = 8'h80;
    uut.data_memory_unit.memory[34] = 8'h00;
    uut.data_memory_unit.memory[35] = 8'h00;

    uut.regfile_unit.registers[1] = 32'd32;

    // LB  x4, 0(x1)
    write_instr(32'd20, 32'h00008203);

    // LBU x5, 0(x1)
    write_instr(32'd24, 32'h0000C283);

    // LH  x6, 0(x1)
    write_instr(32'd28, 32'h00009303);

    // LHU x7, 0(x1)
    write_instr(32'd32, 32'h0000D383);


    // Execute LB.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[4] === 32'hFFFFFF80)
        $display("PASS: LB sign extension");
    else
        $display("FAIL: LB sign extension | x4 = %h",
                 uut.regfile_unit.registers[4]);


    // Execute LBU.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[5] === 32'h00000080)
        $display("PASS: LBU zero extension");
    else
        $display("FAIL: LBU zero extension | x5 = %h",
                 uut.regfile_unit.registers[5]);


    // Execute LH.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[6] === 32'hFFFF8080)
        $display("PASS: LH sign extension");
    else
        $display("FAIL: LH sign extension | x6 = %h",
                 uut.regfile_unit.registers[6]);


    // Execute LHU.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[7] === 32'h00008080)
        $display("PASS: LHU zero extension");
    else
        $display("FAIL: LHU zero extension | x7 = %h",
                 uut.regfile_unit.registers[7]);


    $display("LOAD TEST COMPLETE");
    $finish;
end

endmodule