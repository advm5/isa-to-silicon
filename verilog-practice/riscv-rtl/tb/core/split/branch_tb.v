module branch_tb;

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

    // Start with equal operands so that equality and
    // signed/unsigned comparison cases can be tested separately.
    uut.regfile_unit.registers[1] = 32'd10;
    uut.regfile_unit.registers[2] = 32'd10;

    uut.pc = 32'd56;

    // Branch test program:
    //
    // BEQ  @ PC 56  -> PC 64   taken
    // BNE  @ PC 68  -> PC 72   not taken
    // BLT  @ PC 80  -> PC 84   not taken
    // BGE  @ PC 92  -> PC 100  taken
    //
    // Then:
    // x1 = 0xFFFFFFFF (-1 signed)
    // x2 = 1
    //
    // BLT  @ PC 104 -> PC 112  taken      (signed)
    // BLTU @ PC 116 -> PC 120  not taken  (unsigned)
    // BGE  @ PC 128 -> PC 132  not taken  (signed)
    // BGEU @ PC 140 -> PC 148  taken      (unsigned)

    uut.instruction_memory_unit.memory[14] = 32'h00208463; // BEQ
    uut.instruction_memory_unit.memory[15] = 32'h00100513; // ADDI x10, x0, 1
    uut.instruction_memory_unit.memory[16] = 32'h00200513; // ADDI x10, x0, 2

    uut.instruction_memory_unit.memory[17] = 32'h00209463; // BNE
    uut.instruction_memory_unit.memory[18] = 32'h00300513; // ADDI x10, x0, 3
    uut.instruction_memory_unit.memory[19] = 32'h00400513; // ADDI x10, x0, 4

    uut.instruction_memory_unit.memory[20] = 32'h0020C463; // BLT
    uut.instruction_memory_unit.memory[21] = 32'h00500513; // ADDI x10, x0, 5
    uut.instruction_memory_unit.memory[22] = 32'h00600513; // ADDI x10, x0, 6

    uut.instruction_memory_unit.memory[23] = 32'h0020D463; // BGE
    uut.instruction_memory_unit.memory[24] = 32'h00700513; // ADDI x10, x0, 7
    uut.instruction_memory_unit.memory[25] = 32'h00800513; // ADDI x10, x0, 8

    uut.instruction_memory_unit.memory[26] = 32'h0020C463; // BLT
    uut.instruction_memory_unit.memory[27] = 32'h00900513; // ADDI x10, x0, 9
    uut.instruction_memory_unit.memory[28] = 32'h00A00513; // ADDI x10, x0, 10

    uut.instruction_memory_unit.memory[29] = 32'h0020E463; // BLTU
    uut.instruction_memory_unit.memory[30] = 32'h00B00513; // ADDI x10, x0, 11
    uut.instruction_memory_unit.memory[31] = 32'h00C00513; // ADDI x10, x0, 12

    uut.instruction_memory_unit.memory[32] = 32'h0020D463; // BGE
    uut.instruction_memory_unit.memory[33] = 32'h00D00513; // ADDI x10, x0, 13
    uut.instruction_memory_unit.memory[34] = 32'h00E00513; // ADDI x10, x0, 14

    uut.instruction_memory_unit.memory[35] = 32'h0020F463; // BGEU
    uut.instruction_memory_unit.memory[36] = 32'h00F00513; // ADDI x10, x0, 15
    uut.instruction_memory_unit.memory[37] = 32'h01000513; // ADDI x10, x0, 16


    // BEQ is taken because x1 == x2.
    @(posedge clk);
    #1;

    if (uut.pc === 32'd64)
        $display("PASS: BEQ taken");
    else
        $display("FAIL: BEQ taken | PC = %h", uut.pc);


    // The branch target executes on the following cycle.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd2)
        $display("PASS: BEQ target executed");
    else
        $display("FAIL: BEQ target | x10 = %h",
                 uut.regfile_unit.registers[10]);


    // BNE is not taken because x1 == x2.
    @(posedge clk);
    #1;

    if (uut.pc === 32'd72)
        $display("PASS: BNE not taken");
    else
        $display("FAIL: BNE not taken | PC = %h", uut.pc);


    // Verify sequential execution after the not-taken branch.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd3)
        $display("PASS: BNE sequential path");
    else
        $display("FAIL: BNE sequential path | x10 = %h",
                 uut.regfile_unit.registers[10]);


    // One extra cycle for the preceding instruction to execute.
    // BLT sees equal operands, so the branch is not taken.
    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.pc === 32'd84)
        $display("PASS: BLT not taken");
    else
        $display("FAIL: BLT not taken | PC = %h", uut.pc);


    // Verify sequential execution after the not-taken branch.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd5)
        $display("PASS: BLT sequential path");
    else
        $display("FAIL: BLT sequential path | x10 = %h",
                 uut.regfile_unit.registers[10]);


    // One extra cycle for the preceding instruction to execute.
    // BGE includes equality, so the branch is taken.
    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.pc === 32'd100)
        $display("PASS: BGE taken");
    else
        $display("FAIL: BGE taken | PC = %h", uut.pc);


    // Verify that the branch target executed.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd8)
        $display("PASS: BGE target executed");
    else
        $display("FAIL: BGE target | x10 = %h",
                 uut.regfile_unit.registers[10]);


    // Use the same bit patterns to distinguish signed and unsigned comparisons.
    //
    // 0xFFFFFFFF = -1 when interpreted as signed
    //            = 4294967295 when interpreted as unsigned
    uut.regfile_unit.registers[1] = 32'hFFFFFFFF;
    uut.regfile_unit.registers[2] = 32'h00000001;


    // BLT is signed: -1 < 1, so the branch is taken.
    @(posedge clk);
    #1;

    if (uut.pc === 32'd112)
        $display("PASS: BLT signed taken");
    else
        $display("FAIL: BLT signed taken | PC = %h", uut.pc);


    // Verify the signed BLT target.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd10)
        $display("PASS: BLT signed target");
    else
        $display("FAIL: BLT signed target | x10 = %h",
                 uut.regfile_unit.registers[10]);


    // BLTU is unsigned: 0xFFFFFFFF < 1 is false,
    // so execution continues sequentially.
    @(posedge clk);
    #1;

    if (uut.pc === 32'd120)
        $display("PASS: BLTU not taken");
    else
        $display("FAIL: BLTU not taken | PC = %h", uut.pc);


    // Verify the unsigned sequential path.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd11)
        $display("PASS: BLTU sequential path");
    else
        $display("FAIL: BLTU sequential path | x10 = %h",
                 uut.regfile_unit.registers[10]);


    // One extra cycle for the preceding instruction to execute.
    // BGE is signed: -1 >= 1 is false.
    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.pc === 32'd132)
        $display("PASS: BGE signed not taken");
    else
        $display("FAIL: BGE signed not taken | PC = %h", uut.pc);


    // Verify the signed sequential path.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd13)
        $display("PASS: BGE signed sequential path");
    else
        $display("FAIL: BGE signed sequential path | x10 = %h",
                 uut.regfile_unit.registers[10]);


    // One extra cycle for the preceding instruction to execute.
    // BGEU is unsigned: 0xFFFFFFFF >= 1 is true.
    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.pc === 32'd148)
        $display("PASS: BGEU taken");
    else
        $display("FAIL: BGEU taken | PC = %h", uut.pc);


    // Verify the unsigned branch target.
    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd16)
        $display("PASS: BGEU target");
    else
        $display("FAIL: BGEU target | x10 = %h",
                 uut.regfile_unit.registers[10]);


    $display("BRANCH TEST COMPLETE");
    $finish;
end

endmodule