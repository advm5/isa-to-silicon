module riscv_pipeline_tb;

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

        dut.if_stage_unit.instruction_memory_unit.memory[0]  = 32'h00500093;
        dut.if_stage_unit.instruction_memory_unit.memory[1]  = 32'h00700113;
        dut.if_stage_unit.instruction_memory_unit.memory[2]  = 32'h002081B3;
        dut.if_stage_unit.instruction_memory_unit.memory[3]  = 32'h00119213;
        dut.if_stage_unit.instruction_memory_unit.memory[4]  = 32'h01800293;
        dut.if_stage_unit.instruction_memory_unit.memory[5]  = 32'h00520463;
        dut.if_stage_unit.instruction_memory_unit.memory[6]  = 32'h06300313;
        dut.if_stage_unit.instruction_memory_unit.memory[7]  = 32'h401203B3;
        dut.if_stage_unit.instruction_memory_unit.memory[8]  = 32'h00100413;
        dut.if_stage_unit.instruction_memory_unit.memory[9]  = 32'h00839463;
        dut.if_stage_unit.instruction_memory_unit.memory[10] = 32'h05800493;
        dut.if_stage_unit.instruction_memory_unit.memory[11] = 32'h00300513;
        dut.if_stage_unit.instruction_memory_unit.memory[12] = 32'h00A385B3;
        dut.if_stage_unit.instruction_memory_unit.memory[13] = 32'h0080066F;
        dut.if_stage_unit.instruction_memory_unit.memory[14] = 32'h04D00693;
        dut.if_stage_unit.instruction_memory_unit.memory[15] = 32'h02A00713;

        for (integer i = 16; i < 1024; i = i + 1)
            dut.if_stage_unit.instruction_memory_unit.memory[i] = 32'h00000013;


        for (integer i = 0; i < 32; i = i + 1)
            dut.regfile_unit.registers[i] = 32'b0;

        #10;
        reset = 0;


        repeat (40) begin
            @(posedge clk);
            #1;
        end

        $display("\n========== REGISTER RESULTS ==========");

        for (integer i = 1; i <= 14; i = i + 1)
            $display("x%0d = %0d (0x%08h)",
                    i,
                    dut.regfile_unit.registers[i],
                    dut.regfile_unit.registers[i]);

        $display("======================================\n");

        // repeat (15) begin
        //     @(posedge clk);
        //     #1;
        //     $display("PC=%h | IF instr=%h | ID instr=%h | redirect=%b target=%h",
        //              dut.if_pc,
        //              dut.if_instruction,
        //              dut.id_instruction,
        //              dut.redirect_enable,
        //              dut.redirect_addr);
        // end

        if (dut.regfile_unit.registers[3]  !== 32'd12) $display("FAIL: x3");
        if (dut.regfile_unit.registers[4]  !== 32'd24) $display("FAIL: x4");
        if (dut.regfile_unit.registers[6]  !== 32'd0)  $display("FAIL: x6 - branch flush");
        if (dut.regfile_unit.registers[7]  !== 32'd19) $display("FAIL: x7");
        if (dut.regfile_unit.registers[9]  !== 32'd0)  $display("FAIL: x9 - branch flush");
        if (dut.regfile_unit.registers[11] !== 32'd22) $display("FAIL: x11");
        if (dut.regfile_unit.registers[12] !== 32'd56) $display("FAIL: x12 - JAL return address");
        if (dut.regfile_unit.registers[13] !== 32'd0)  $display("FAIL: x13 - JAL flush");
        if (dut.regfile_unit.registers[14] !== 32'd42) $display("FAIL: x14");

        $display("Register checks completed.");
        $finish;

        $finish;
    end

endmodule