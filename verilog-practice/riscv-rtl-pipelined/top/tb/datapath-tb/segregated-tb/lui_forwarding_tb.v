module lui_forwarding_tb;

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

        // distance 1: LUI immediately followed by the dependent ADDI
        dut.if_stage_unit.instruction_memory_unit.memory[0]  = 32'h123450B7; // lui  x1,0x12345
        dut.if_stage_unit.instruction_memory_unit.memory[1]  = 32'h67808093; // addi x1,x1,0x678
        dut.if_stage_unit.instruction_memory_unit.memory[2]  = 32'h00000013; // nop
        dut.if_stage_unit.instruction_memory_unit.memory[3]  = 32'h00000013; // nop
        dut.if_stage_unit.instruction_memory_unit.memory[4]  = 32'h00000013; // nop

        // distance 2: one NOP between
        dut.if_stage_unit.instruction_memory_unit.memory[5]  = 32'h12345137; // lui  x2,0x12345
        dut.if_stage_unit.instruction_memory_unit.memory[6]  = 32'h00000013; // nop
        dut.if_stage_unit.instruction_memory_unit.memory[7]  = 32'h67810113; // addi x2,x2,0x678
        dut.if_stage_unit.instruction_memory_unit.memory[8]  = 32'h00000013; // nop
        dut.if_stage_unit.instruction_memory_unit.memory[9]  = 32'h00000013; // nop
        dut.if_stage_unit.instruction_memory_unit.memory[10] = 32'h00000013; // nop

        // distance 3: two NOPs between
        dut.if_stage_unit.instruction_memory_unit.memory[11] = 32'h123451B7; // lui  x3,0x12345
        dut.if_stage_unit.instruction_memory_unit.memory[12] = 32'h00000013; // nop
        dut.if_stage_unit.instruction_memory_unit.memory[13] = 32'h00000013; // nop
        dut.if_stage_unit.instruction_memory_unit.memory[14] = 32'h67818193; // addi x3,x3,0x678

        for (integer i = 15; i < 1024; i = i + 1)
            dut.if_stage_unit.instruction_memory_unit.memory[i] = 32'h00000013;

        for (integer i = 0; i < 32; i = i + 1)
            dut.regfile_unit.registers[i] = 32'b0;

        #10;
        reset = 0;

        repeat (40) begin
            @(posedge clk);
            #1;
        end

        $display("x1 (LUI,ADDI back-to-back)  = 0x%08h", dut.regfile_unit.registers[1]);
        $display("x2 (one NOP between)        = 0x%08h", dut.regfile_unit.registers[2]);
        $display("x3 (two NOPs between)       = 0x%08h", dut.regfile_unit.registers[3]);

        if (dut.regfile_unit.registers[1] !== 32'h12345678) $display("FAIL: LUI->ADDI distance 1");
        else                                                $display("PASS: LUI->ADDI distance 1");
        if (dut.regfile_unit.registers[2] !== 32'h12345678) $display("FAIL: LUI->ADDI distance 2");
        else                                                $display("PASS: LUI->ADDI distance 2");
        if (dut.regfile_unit.registers[3] !== 32'h12345678) $display("FAIL: LUI->ADDI distance 3");
        else                                                $display("PASS: LUI->ADDI distance 3");

        $finish;
    end

endmodule