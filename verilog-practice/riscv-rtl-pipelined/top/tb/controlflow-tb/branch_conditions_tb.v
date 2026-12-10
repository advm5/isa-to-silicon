
module branch_conditions_tb;

    reg clk;
    reg reset;

    riscv_pipeline dut (
        .clk(clk),
        .reset(reset)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        dut.if_stage_unit.instruction_memory_unit.memory[0]  = 32'h00108463; // beq x1,x2,+8
        dut.if_stage_unit.instruction_memory_unit.memory[1]  = 32'h01100313; // addi x6,x0,17 (flushed)
        dut.if_stage_unit.instruction_memory_unit.memory[2]  = 32'h00208463; // beq x1,x1,+8
        dut.if_stage_unit.instruction_memory_unit.memory[3]  = 32'h01200393; // addi x7,x0,18 (executed)

        dut.if_stage_unit.instruction_memory_unit.memory[4]  = 32'h00209463; // bne x1,x2,+8
        dut.if_stage_unit.instruction_memory_unit.memory[5]  = 32'h01300413; // addi x8,x0,19 (flushed)
        dut.if_stage_unit.instruction_memory_unit.memory[6]  = 32'h00109463; // bne x1,x1,+8
        dut.if_stage_unit.instruction_memory_unit.memory[7]  = 32'h01400493; // addi x9,x0,20 (executed)

        dut.if_stage_unit.instruction_memory_unit.memory[8]  = 32'h0020C463; // blt x1,x2,+8
        dut.if_stage_unit.instruction_memory_unit.memory[9]  = 32'h01500513; // addi x10,x0,21 (flushed)
        dut.if_stage_unit.instruction_memory_unit.memory[10] = 32'h00114463; // blt x1,x2,+8
        dut.if_stage_unit.instruction_memory_unit.memory[11] = 32'h01600593; // addi x11,x0,22 (flushed)

        dut.if_stage_unit.instruction_memory_unit.memory[12] = 32'h0010D463; // bge x1,x1,+8
        dut.if_stage_unit.instruction_memory_unit.memory[13] = 32'h01700613; // addi x12,x0,23 (flushed)
        dut.if_stage_unit.instruction_memory_unit.memory[14] = 32'h0020D463; // bge x1,x2,+8
        dut.if_stage_unit.instruction_memory_unit.memory[15] = 32'h01800693; // addi x13,x0,24 (executed)

        dut.if_stage_unit.instruction_memory_unit.memory[16] = 32'h0020E463; // bltu x1,x2,+8
        dut.if_stage_unit.instruction_memory_unit.memory[17] = 32'h01900713; // addi x14,x0,25 (flushed)
        dut.if_stage_unit.instruction_memory_unit.memory[18] = 32'h00116463; // bltu x1,x2,+8
        dut.if_stage_unit.instruction_memory_unit.memory[19] = 32'h01A00793; // addi x15,x0,26 (flushed)

        dut.if_stage_unit.instruction_memory_unit.memory[20] = 32'h0010F463; // bgeu x1,x1,+8
        dut.if_stage_unit.instruction_memory_unit.memory[21] = 32'h01B00813; // addi x16,x0,27 (flushed)
        dut.if_stage_unit.instruction_memory_unit.memory[22] = 32'h0020F463; // bgeu x1,x2,+8
        dut.if_stage_unit.instruction_memory_unit.memory[23] = 32'h01C00893; // addi x17,x0,28 (executed)

        for (integer i = 24; i < 1024; i = i + 1)
            dut.if_stage_unit.instruction_memory_unit.memory[i] = 32'h00000013;

        for (integer i = 0; i < 32; i = i + 1)
            dut.regfile_unit.registers[i] = 32'b0;

        dut.regfile_unit.registers[1] = 32'd10;
        dut.regfile_unit.registers[2] = 32'd20;

        #10;
        reset = 0;

        repeat (100) begin
            @(posedge clk);
            #1;
        end

        if (dut.regfile_unit.registers[6] !== 32'd0)
            $display("FAIL: BEQ taken flush");

        if (dut.regfile_unit.registers[7] !== 32'd18)
            $display("FAIL: BEQ not-taken");

        if (dut.regfile_unit.registers[8] !== 32'd0)
            $display("FAIL: BNE taken flush");

        if (dut.regfile_unit.registers[9] !== 32'd20)
            $display("FAIL: BNE not-taken");

        if (dut.regfile_unit.registers[10] !== 32'd0)
            $display("FAIL: BLT taken flush");

        if (dut.regfile_unit.registers[11] !== 32'd22)
            $display("FAIL: BLT not-taken");

        if (dut.regfile_unit.registers[12] !== 32'd0)
            $display("FAIL: BGE taken flush");

        if (dut.regfile_unit.registers[13] !== 32'd24)
            $display("FAIL: BGE not-taken");

        if (dut.regfile_unit.registers[14] !== 32'd0)
            $display("FAIL: BLTU taken flush");

        if (dut.regfile_unit.registers[15] !== 32'd26)
            $display("FAIL: BLTU not-taken");

        if (dut.regfile_unit.registers[16] !== 32'd0)
            $display("FAIL: BGEU taken flush");

        if (dut.regfile_unit.registers[17] !== 32'd28)
            $display("FAIL: BGEU not-taken");


        for (integer i = 6; i <= 17; i = i + 1)
            $display("x%0d = %0d (0x%08h)",
                     i,
                     dut.regfile_unit.registers[i],
                     dut.regfile_unit.registers[i]);

        $display("Branch condition checks completed.");

        $finish;
    end

endmodule
