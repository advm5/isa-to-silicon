
module stall_flush_interaction_tb;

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

        dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h06400093; // addi x1,x0,100
        dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h00700113; // addi x2,x0,7
        dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h0000A283; // lw x5,0(x1)
        dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00228333; // add x6,x5,x2
        dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00318463; // beq x3,x3,+8
        dut.if_stage_unit.instruction_memory_unit.memory[5] = 32'h06300393; // addi x7,x0,99 (wrong path)
        dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h02A00413; // addi x8,x0,42
        dut.if_stage_unit.instruction_memory_unit.memory[7] = 32'h00900493; // addi x9,x0,9

        for (integer i = 8; i < 1024; i = i + 1)
            dut.if_stage_unit.instruction_memory_unit.memory[i] = 32'h00000013;

        for (integer i = 0; i < 32; i = i + 1)
            dut.regfile_unit.registers[i] = 32'b0;

        dut.mem_stage_unit.data_memory_unit.memory[100] = 8'h0A;
        dut.mem_stage_unit.data_memory_unit.memory[101] = 8'h00;
        dut.mem_stage_unit.data_memory_unit.memory[102] = 8'h00;
        dut.mem_stage_unit.data_memory_unit.memory[103] = 8'h00;

        #10;
        reset = 0;

        repeat (100) begin
            @(posedge clk);
            #1;
        end

        if (dut.regfile_unit.registers[5] !== 32'd10)
            $display("FAIL: Load result");

        if (dut.regfile_unit.registers[6] !== 32'd17)
            $display("FAIL: Load-use stall / dependent ADD");

        if (dut.regfile_unit.registers[7] !== 32'd0)
            $display("FAIL: Branch wrong-path flush");

        if (dut.regfile_unit.registers[8] !== 32'd42)
            $display("FAIL: Branch target execution");

        if (dut.regfile_unit.registers[9] !== 32'd9)
            $display("FAIL: Execution after branch target");

        $display("x5 = %0d", dut.regfile_unit.registers[5]);
        $display("x6 = %0d", dut.regfile_unit.registers[6]);
        $display("x7 = %0d", dut.regfile_unit.registers[7]);
        $display("x8 = %0d", dut.regfile_unit.registers[8]);
        $display("x9 = %0d", dut.regfile_unit.registers[9]);

        $finish;
    end

endmodule
