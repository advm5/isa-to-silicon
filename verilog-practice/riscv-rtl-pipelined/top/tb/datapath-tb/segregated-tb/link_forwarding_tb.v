module link_forwarding_tb;

    reg clk;
    reg reset;

    riscv_pipeline dut (
        .clk(clk),
        .reset(reset)
    );

    always #5 clk = ~clk;

    task clear_state;
        integer i;
        begin
            for (i = 0; i < 1024; i = i + 1)
                dut.if_stage_unit.instruction_memory_unit.memory[i] = 32'h00000013;
            for (i = 0; i < 32; i = i + 1)
                dut.regfile_unit.registers[i] = 32'b0;
        end
    endtask

    initial begin
        clk = 0;

        // ---------------- Program A ----------------
        reset = 1;
        clear_state;
        dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h00c000ef; // jal  x1, +12   -> idx 3
        dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h00100a13; // addi x20,x0,1  (return point)
        dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h00c0006f; // jal  x0, +12   -> idx 5
        dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00008067; // jalr x0,0(x1)  (ret)
        dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00100a93; // addi x21,x0,1  (flushed)

        #10;
        reset = 0;
        repeat (40) begin
            @(posedge clk);
            #1;
        end

        $display("A: x1=0x%08h x20=%0d x21=%0d",
                 dut.regfile_unit.registers[1], dut.regfile_unit.registers[20], dut.regfile_unit.registers[21]);
        if (dut.regfile_unit.registers[1]  !== 32'd4) $display("FAIL A: JAL link value x1");
        if (dut.regfile_unit.registers[20] !== 32'd1) $display("FAIL A: ret did not return to the link address");
        if (dut.regfile_unit.registers[21] !== 32'd0) $display("FAIL A: wrong-path instruction executed");
        if (dut.regfile_unit.registers[1] === 32'd4 && dut.regfile_unit.registers[20] === 32'd1 &&
            dut.regfile_unit.registers[21] === 32'd0)
            $display("PASS A: JAL link forwarded into JALR at the jump target");

        // ---------------- Program B ----------------
        @(negedge clk);
        reset = 1;
        clear_state;
        dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h01800793; // addi x15,x0,24  (target = idx 6)
        dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h000785e7; // jalr x11,0(x15) (link = 16)
        dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00100b93; // addi x23,x0,1   (flushed)
        dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h00f59663; // bne  x11,x15,+12 -> idx 9
        dut.if_stage_unit.instruction_memory_unit.memory[7] = 32'h00100b13; // addi x22,x0,1   (only if bne not taken)

        @(posedge clk);
        @(posedge clk);
        @(negedge clk);
        reset = 0;
        repeat (40) begin
            @(posedge clk);
            #1;
        end

        $display("B: x11=0x%08h x15=0x%08h x22=%0d x23=%0d",
                 dut.regfile_unit.registers[11], dut.regfile_unit.registers[15],
                 dut.regfile_unit.registers[22], dut.regfile_unit.registers[23]);
        if (dut.regfile_unit.registers[11] !== 32'd16) $display("FAIL B: JALR link value x11");
        if (dut.regfile_unit.registers[22] !== 32'd0)  $display("FAIL B: bne saw the wrong value for the link register");
        if (dut.regfile_unit.registers[23] !== 32'd0)  $display("FAIL B: wrong-path instruction executed");
        if (dut.regfile_unit.registers[11] === 32'd16 && dut.regfile_unit.registers[22] === 32'd0 &&
            dut.regfile_unit.registers[23] === 32'd0)
            $display("PASS B: JALR link forwarded into BNE at the jump target");

        $finish;
    end

endmodule