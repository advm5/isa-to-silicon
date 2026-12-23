module load_store_load_tb;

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

        dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h06400093;
        dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h0000A283;
        dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h0022A023;
        dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h0002A303;

        for (integer i = 4; i < 1024; i = i + 1)
            dut.if_stage_unit.instruction_memory_unit.memory[i] = 32'h00000013;

        dut.mem_stage_unit.data_memory_unit.memory[100] = 8'd200;
        dut.mem_stage_unit.data_memory_unit.memory[101] = 8'd0;
        dut.mem_stage_unit.data_memory_unit.memory[102] = 8'd0;
        dut.mem_stage_unit.data_memory_unit.memory[103] = 8'd0;
        
        for (integer i = 0; i < 32; i = i + 1)
            dut.regfile_unit.registers[i] = 32'b0;

        dut.regfile_unit.registers[2] = 32'd42;

        #10;
        reset = 0;


        repeat (20) begin
            @(posedge clk);
            #1;
        end

        if (dut.regfile_unit.registers[5] !== 32'd200)
            $display("FAIL: x5");

        if (dut.regfile_unit.registers[6] !== 32'd42)
            $display("FAIL: x6");

        if (dut.mem_stage_unit.data_memory_unit.memory[200] !== 8'h2A)
            $display("FAIL: memory[200]");
        
        if (dut.mem_stage_unit.data_memory_unit.memory[201] !== 8'h00)
            $display("FAIL: memory[201]");

        if (dut.mem_stage_unit.data_memory_unit.memory[202] !== 8'h00)
            $display("FAIL: memory[202]");

        if (dut.mem_stage_unit.data_memory_unit.memory[203] !== 8'h00)
            $display("FAIL: memory[203]");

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