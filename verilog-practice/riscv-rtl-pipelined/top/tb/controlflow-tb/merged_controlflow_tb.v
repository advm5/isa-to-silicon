`timescale 1ns/1ps

module merged_controlflow_tb;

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
            for (i = 0; i < 4096; i = i + 1)
                dut.mem_stage_unit.data_memory_unit.memory[i] = 8'b0;
        end
    endtask

    task reset_pipeline;
        begin
            reset = 1;
            repeat (2) @(posedge clk);
            @(negedge clk);
            reset = 0;
        end
    endtask

    task back_to_back;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h00108463;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h00210663;
            dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h00800393;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00109463;
            dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00210463;
            dut.if_stage_unit.instruction_memory_unit.memory[5] = 32'h01400413;
            dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h0080006F;
            dut.if_stage_unit.instruction_memory_unit.memory[7] = 32'h00108463;
            dut.if_stage_unit.instruction_memory_unit.memory[8] = 32'h02000493;
            dut.if_stage_unit.instruction_memory_unit.memory[9] = 32'h0080056F;
            dut.if_stage_unit.instruction_memory_unit.memory[10] = 32'h00108463;
            dut.if_stage_unit.instruction_memory_unit.memory[11] = 32'h0080006F;
            dut.if_stage_unit.instruction_memory_unit.memory[12] = 32'h03000593;
            dut.if_stage_unit.instruction_memory_unit.memory[13] = 32'h03400613;
            dut.regfile_unit.registers[1] = 32'd10;
            dut.regfile_unit.registers[2] = 32'd20;

            reset_pipeline;
            repeat (100) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[7] !== 32'd8)
                $display("FAIL back-to-back: first branch redirection");
            if (dut.regfile_unit.registers[8] !== 32'd0)
                $display("FAIL back-to-back: branch redirection");
            if (dut.regfile_unit.registers[9] !== 32'd32)
                $display("FAIL back-to-back: JAL redirection");
            if (dut.regfile_unit.registers[10] !== 32'd40)
                $display("FAIL back-to-back: JAL return address");
            if (dut.regfile_unit.registers[11] !== 32'd0)
                $display("FAIL back-to-back: second JAL wrong path");
            if (dut.regfile_unit.registers[12] !== 32'd52)
                $display("FAIL back-to-back: second JAL target");
        end
    endtask

    task branch_conditions;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h00108463;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h01100313;
            dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h00208463;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h01200393;
            dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00209463;
            dut.if_stage_unit.instruction_memory_unit.memory[5] = 32'h01300413;
            dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h00109463;
            dut.if_stage_unit.instruction_memory_unit.memory[7] = 32'h01400493;
            dut.if_stage_unit.instruction_memory_unit.memory[8] = 32'h0020C463;
            dut.if_stage_unit.instruction_memory_unit.memory[9] = 32'h01500513;
            dut.if_stage_unit.instruction_memory_unit.memory[10] = 32'h00114463;
            dut.if_stage_unit.instruction_memory_unit.memory[11] = 32'h01600593;
            dut.if_stage_unit.instruction_memory_unit.memory[12] = 32'h0010D463;
            dut.if_stage_unit.instruction_memory_unit.memory[13] = 32'h01700613;
            dut.if_stage_unit.instruction_memory_unit.memory[14] = 32'h0020D463;
            dut.if_stage_unit.instruction_memory_unit.memory[15] = 32'h01800693;
            dut.if_stage_unit.instruction_memory_unit.memory[16] = 32'h0020E463;
            dut.if_stage_unit.instruction_memory_unit.memory[17] = 32'h01900713;
            dut.if_stage_unit.instruction_memory_unit.memory[18] = 32'h00116463;
            dut.if_stage_unit.instruction_memory_unit.memory[19] = 32'h01A00793;
            dut.if_stage_unit.instruction_memory_unit.memory[20] = 32'h0010F463;
            dut.if_stage_unit.instruction_memory_unit.memory[21] = 32'h01B00813;
            dut.if_stage_unit.instruction_memory_unit.memory[22] = 32'h0020F463;
            dut.if_stage_unit.instruction_memory_unit.memory[23] = 32'h01C00893;
            dut.regfile_unit.registers[1] = 32'd10;
            dut.regfile_unit.registers[2] = 32'd20;

            reset_pipeline;
            repeat (100) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[6] !== 32'd0)
                $display("FAIL branches: BEQ taken flush");
            if (dut.regfile_unit.registers[7] !== 32'd18)
                $display("FAIL branches: BEQ not taken");
            if (dut.regfile_unit.registers[8] !== 32'd0)
                $display("FAIL branches: BNE taken flush");
            if (dut.regfile_unit.registers[9] !== 32'd20)
                $display("FAIL branches: BNE not taken");
            if (dut.regfile_unit.registers[10] !== 32'd0)
                $display("FAIL branches: BLT taken flush");
            if (dut.regfile_unit.registers[11] !== 32'd22)
                $display("FAIL branches: BLT not taken");
            if (dut.regfile_unit.registers[12] !== 32'd0)
                $display("FAIL branches: BGE taken flush");
            if (dut.regfile_unit.registers[13] !== 32'd24)
                $display("FAIL branches: BGE not taken");
            if (dut.regfile_unit.registers[14] !== 32'd0)
                $display("FAIL branches: BLTU taken flush");
            if (dut.regfile_unit.registers[15] !== 32'd26)
                $display("FAIL branches: BLTU not taken");
            if (dut.regfile_unit.registers[16] !== 32'd0)
                $display("FAIL branches: BGEU taken flush");
            if (dut.regfile_unit.registers[17] !== 32'd28)
                $display("FAIL branches: BGEU not taken");
        end
    endtask

    task jalr_control;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h000082E7;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h00100413;
            dut.if_stage_unit.instruction_memory_unit.memory[20] = 32'h00900493;
            dut.if_stage_unit.instruction_memory_unit.memory[21] = 32'h03E00193;
            dut.if_stage_unit.instruction_memory_unit.memory[22] = 32'h003183E7;
            dut.if_stage_unit.instruction_memory_unit.memory[23] = 32'h00A00513;
            dut.if_stage_unit.instruction_memory_unit.memory[16] = 32'h00B00593;
            dut.regfile_unit.registers[1] = 32'h00000051;

            reset_pipeline;
            repeat (100) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[5] !== 32'd4)
                $display("FAIL JALR: first return address");
            if (dut.regfile_unit.registers[9] !== 32'd9)
                $display("FAIL JALR: first target execution");
            if (dut.regfile_unit.registers[8] !== 32'd0)
                $display("FAIL JALR: first wrong path");
            if (dut.regfile_unit.registers[3] !== 32'd62)
                $display("FAIL JALR: dependency producer");
            if (dut.regfile_unit.registers[7] !== 32'd92)
                $display("FAIL JALR: second return address");
            if (dut.regfile_unit.registers[11] !== 32'd11)
                $display("FAIL JALR: second target execution");
            if (dut.regfile_unit.registers[10] !== 32'd0)
                $display("FAIL JALR: second wrong path");
        end
    endtask

    task stall_flush;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h06400093;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h00700113;
            dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h0000A283;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00228333;
            dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00318463;
            dut.if_stage_unit.instruction_memory_unit.memory[5] = 32'h06300393;
            dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h02A00413;
            dut.if_stage_unit.instruction_memory_unit.memory[7] = 32'h00900493;
            dut.mem_stage_unit.data_memory_unit.memory[100] = 8'h0A;

            reset_pipeline;
            repeat (100) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[5] !== 32'd10)
                $display("FAIL stall-flush: load result");
            if (dut.regfile_unit.registers[6] !== 32'd17)
                $display("FAIL stall-flush: load-use stall");
            if (dut.regfile_unit.registers[7] !== 32'd0)
                $display("FAIL stall-flush: branch wrong path");
            if (dut.regfile_unit.registers[8] !== 32'd42)
                $display("FAIL stall-flush: branch target");
            if (dut.regfile_unit.registers[9] !== 32'd9)
                $display("FAIL stall-flush: execution after target");
        end
    endtask

    initial begin
        clk = 0;
        back_to_back;
        branch_conditions;
        jalr_control;
        stall_flush;
        $display("Merged control-flow checks completed.");
        $finish;
    end

endmodule
