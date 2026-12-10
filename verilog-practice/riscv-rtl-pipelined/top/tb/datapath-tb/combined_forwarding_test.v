module combined_tb;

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

        dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h00A00093;
        dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h01400113;
        dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h002081B3;
        dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00100213;
        dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00220213;
        dut.if_stage_unit.instruction_memory_unit.memory[5] = 32'h00320213;
        dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h004202B3;

        for (integer i = 7; i < 1024; i = i + 1)
            dut.if_stage_unit.instruction_memory_unit.memory[i] = 32'h00000013;

        for (integer i = 0; i < 32; i = i + 1)
            dut.regfile_unit.registers[i] = 32'b0;

        #10;
        reset = 0;


        repeat (15) begin
            @(posedge clk);
            #1;
        end
            
        if (dut.regfile_unit.registers[1] !== 32'd10)
            $display("FAIL: x1");

        if (dut.regfile_unit.registers[2] !== 32'd20)
            $display("FAIL: x2");

        if (dut.regfile_unit.registers[3] !== 32'd30)
            $display("FAIL: x3");

        if (dut.regfile_unit.registers[4] !== 32'd6)
            $display("FAIL: x4");

        if (dut.regfile_unit.registers[5] !== 32'd12)
            $display("FAIL: x5");


        for (integer i = 1; i <= 10; i = i + 1)
            $display("x%0d = %0d (0x%08h)",
                    i,
                    dut.regfile_unit.registers[i],
                    dut.regfile_unit.registers[i]);

        $display("Register checks completed.");
        $finish;

        $finish;
    end

endmodule