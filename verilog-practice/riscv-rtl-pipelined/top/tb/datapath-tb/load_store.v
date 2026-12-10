module load_store_tb;

    reg clk;
    reg reset;

    riscv_pipeline dut (
        .clk(clk),
        .reset(reset)
    );
    // always @(posedge dut.mem_stage_unit.data_memory_unit.clk) begin
    //     $display("DATA MEMORY CLOCK EDGE: clk=%b write=%b addr=%h",
    //         dut.mem_stage_unit.data_memory_unit.clk,
    //         dut.mem_stage_unit.data_memory_unit.mem_write,
    //         dut.mem_stage_unit.data_memory_unit.address);
    // end
    always #5 clk = ~clk;
    initial begin
        clk = 0;
        reset = 1;

        dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h06400093;
        dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h0000A283;
        dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h0050A223;
        dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h0040A303;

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


        repeat (20) begin
            @(posedge clk);
            #1;

            // $display(
            //     "EX: fwdB=%b WB_data=%h forwarded=%h | MEM: write=%b addr=%h data=%h",
            //     dut.forward_ex_b,
            //     dut.writeback_data,
            //     dut.ex_forwarded_rs2,
            //     dut.mem_mem_write,
            //     dut.mem_alu_result,
            //     dut.mem_rs2_data
            // );

            // $display("CLOCKS: TB=%b TOP=%b MEM_STAGE=%b DATA_MEMORY=%b",
            //     clk,
            //     dut.clk,
            //     dut.mem_stage_unit.clk,
            //     dut.mem_stage_unit.data_memory_unit.clk
            // );

            // $display(
            //     "MEM: write=%b size=%b addr=%h data=%h",
            //     dut.mem_mem_write,
            //     dut.mem_mem_size,
            //     dut.mem_alu_result,
            //     dut.mem_rs2_data
            // );


            // $display("Internal memory[104] = %h",
            //     dut.mem_stage_unit.data_memory_unit.memory[104]);
        end

        // $display("MEM[100] = %h", dut.mem_stage_unit.data_memory_unit.memory[100]);
        // $display("MEM[101] = %h", dut.mem_stage_unit.data_memory_unit.memory[101]);
        // $display("MEM[102] = %h", dut.mem_stage_unit.data_memory_unit.memory[102]);
        // $display("MEM[103] = %h", dut.mem_stage_unit.data_memory_unit.memory[103]);

        // $display("MEM[104] = %h", dut.mem_stage_unit.data_memory_unit.memory[104]);
        // $display("MEM[105] = %h", dut.mem_stage_unit.data_memory_unit.memory[105]);
        // $display("MEM[106] = %h", dut.mem_stage_unit.data_memory_unit.memory[106]);
        // $display("MEM[107] = %h", dut.mem_stage_unit.data_memory_unit.memory[107]);
            
        if (dut.regfile_unit.registers[5] !== 32'd10)
            $display("FAIL: x5");

        if (dut.regfile_unit.registers[6] !== 32'd10)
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