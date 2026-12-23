module load_use_tb;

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
        dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h00700113;
        dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h0000A283;
        dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00228333;

        for (integer i = 4; i < 1024; i = i + 1)
            dut.if_stage_unit.instruction_memory_unit.memory[i] = 32'h00000013;

        dut.mem_stage_unit.data_memory_unit.memory[100] = 8'd10;
        dut.mem_stage_unit.data_memory_unit.memory[101] = 8'd0;
        dut.mem_stage_unit.data_memory_unit.memory[102] = 8'd0;
        dut.mem_stage_unit.data_memory_unit.memory[103] = 8'd0;

        for (integer i = 0; i < 32; i = i + 1)
            dut.regfile_unit.registers[i] = 32'b0;

        #10;
        reset = 0;


        repeat (10) begin
            @(posedge clk);
            #1;


            // $display("ID TRACE: instr=%h rs1=%0d rs2=%0d used1=%b used2=%b rf1=%0d rf2=%0d stall_id=%b flush_ex=%b",
            //     dut.id_instruction,
            //     dut.id_rs1,
            //     dut.id_rs2,
            //     dut.id_rs1_used,
            //     dut.id_rs2_used,
            //     dut.rf_read_data1,
            //     dut.rf_read_data2,
            //     dut.stall_id,
            //     dut.flush_ex
            // );
            // $display(
            //     "PC=%h | ID=%h | EX rd=%0d mem_read=%b | EX rs1=%0d rs2=%0d | fwdA=%b fwdB=%b | MEM rd=%0d mem_read=%b | WB rd=%0d data=%h",
            //     dut.if_pc,
            //     dut.id_instruction,
            //     dut.ex_rd,
            //     dut.ex_mem_read,
            //     dut.ex_rs1,
            //     dut.ex_rs2,
            //     dut.forward_ex_a,
            //     dut.forward_ex_b,
            //     dut.mem_rd,
            //     dut.mem_mem_read,
            //     dut.wb_rd_out,
            //     dut.writeback_data
            // );
        end
            
        if (dut.regfile_unit.registers[1] !== 32'd100)
            $display("FAIL: x1");

        if (dut.regfile_unit.registers[2] !== 32'd7)
            $display("FAIL: x2");

        if (dut.regfile_unit.registers[5] !== 32'd10)
            $display("FAIL: x5");

        if (dut.regfile_unit.registers[6] !== 32'd17)
            $display("FAIL: x6");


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