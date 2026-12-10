
module back_to_back_tb;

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

        dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h00108463; // beq x1,x1,+8 (taken)
        dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h00210663; // beq x2,x2,+12 (must flush)
        dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h00800393; // addi x7,x0,8 (must execute)


        dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00109463; // bne x1,x1,+8 (not taken)
        dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00210463; // beq x2,x2,+8 (taken)
        dut.if_stage_unit.instruction_memory_unit.memory[5] = 32'h01400413; // addi x8,x0,20 (must flush)

        dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h0080006F; // jal x0,+8
        dut.if_stage_unit.instruction_memory_unit.memory[7] = 32'h00108463; // beq x1,x1,+8 (must flush)
        dut.if_stage_unit.instruction_memory_unit.memory[8] = 32'h02000493; // addi x9,x0,32 (must execute)

        dut.if_stage_unit.instruction_memory_unit.memory[9]  = 32'h0080056F; // jal x10,+8
        dut.if_stage_unit.instruction_memory_unit.memory[10] = 32'h00108463; // beq x1,x1,+8 (must flush)
        dut.if_stage_unit.instruction_memory_unit.memory[11] = 32'h0080006F; // jal x0,+8
        dut.if_stage_unit.instruction_memory_unit.memory[12] = 32'h03000593; // addi x11,x0,48 (must flush)
        dut.if_stage_unit.instruction_memory_unit.memory[13] = 32'h03400613; // addi x12,x0,52 (must execute)

        for (integer i = 14; i < 1024; i = i + 1)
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

        if (dut.regfile_unit.registers[7] !== 32'd8) begin
            $display("FAIL: First branch redirection / wrong-path branch flush");
        end

        if (dut.regfile_unit.registers[8] !== 32'd0) begin
            $display("FAIL: Back-to-back branch redirection");
        end

        if (dut.regfile_unit.registers[9] !== 32'd32) begin
            $display("FAIL: JAL redirection / wrong-path branch flush");
        end

        if (dut.regfile_unit.registers[10] !== 32'd40) begin
            $display("FAIL: JAL return address");
        end

        if (dut.regfile_unit.registers[11] !== 32'd0) begin
            $display("FAIL: Second JAL wrong-path flush");
        end

        if (dut.regfile_unit.registers[12] !== 32'd52) begin
            $display("FAIL: Second JAL target execution");
        end


        for (integer i = 7; i <= 12; i = i + 1)
            $display("x%0d = %0d (0x%08h)",
                     i,
                     dut.regfile_unit.registers[i],
                     dut.regfile_unit.registers[i]);

        $finish;
    end

endmodule
