
module jalr_tb;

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

        dut.if_stage_unit.instruction_memory_unit.memory[0] =
            32'h000082E7; // jalr x5, 0(x1)

        dut.if_stage_unit.instruction_memory_unit.memory[1] =
            32'h00100413; // addi x8,x0,1 (wrong path)

        dut.if_stage_unit.instruction_memory_unit.memory[20] =
            32'h00900493; // addi x9,x0,9

        dut.if_stage_unit.instruction_memory_unit.memory[21] =
            32'h03E00193; // addi x3,x0,62

        dut.if_stage_unit.instruction_memory_unit.memory[22] =
            32'h003183E7; // jalr x7,3(x3)

        dut.if_stage_unit.instruction_memory_unit.memory[23] =
            32'h00A00513; // addi x10,x0,10 (wrong path)

        dut.if_stage_unit.instruction_memory_unit.memory[16] =
            32'h00B00593; // addi x11,x0,11

        for (integer i = 1; i < 1024; i = i + 1)
            if (i != 16 && i != 20 && i != 21 &&
                i != 22 && i != 23)
                dut.if_stage_unit.instruction_memory_unit.memory[i] =
                    32'h00000013;

        for (integer i = 0; i < 32; i = i + 1)
            dut.regfile_unit.registers[i] = 32'b0;

        dut.regfile_unit.registers[1] = 32'h00000051;

        #10;
        reset = 0;

        repeat (100) begin
            @(posedge clk);
            #1;
        end

        if (dut.regfile_unit.registers[5] !== 32'd4) begin
            $display("FAIL: First JALR return address");
        end

        if (dut.regfile_unit.registers[9] !== 32'd9) begin
            $display("FAIL: First JALR target execution");
        end

        if (dut.regfile_unit.registers[8] !== 32'd0) begin
            $display("FAIL: First JALR wrong-path flush");
        end

        if (dut.regfile_unit.registers[3] !== 32'd62) begin
            $display("FAIL: JALR dependency producer");
        end

        if (dut.regfile_unit.registers[7] !== 32'd92) begin
            $display("FAIL: Second JALR return address");
        end

        if (dut.regfile_unit.registers[11] !== 32'd11) begin
            $display("FAIL: Second JALR target execution");
        end

        if (dut.regfile_unit.registers[10] !== 32'd0) begin
            $display("FAIL: Second JALR wrong-path flush");
        end


        $display("x3  = %0d", dut.regfile_unit.registers[3]);
        $display("x5  = %0d", dut.regfile_unit.registers[5]);
        $display("x7  = %0d", dut.regfile_unit.registers[7]);
        $display("x8  = %0d", dut.regfile_unit.registers[8]);
        $display("x9  = %0d", dut.regfile_unit.registers[9]);
        $display("x10 = %0d", dut.regfile_unit.registers[10]);
        $display("x11 = %0d", dut.regfile_unit.registers[11]);


        $finish;
    end

endmodule
