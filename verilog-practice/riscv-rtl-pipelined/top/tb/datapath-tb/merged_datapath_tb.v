`timescale 1ns/1ps

module merged_datapath_tb;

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

    task combined_forwarding;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h00A00093;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h01400113;
            dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h002081B3;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00100213;
            dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00220213;
            dut.if_stage_unit.instruction_memory_unit.memory[5] = 32'h00320213;
            dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h004202B3;

            reset_pipeline;
            repeat (15) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[1] !== 32'd10)
                $display("FAIL combined: x1");
            if (dut.regfile_unit.registers[2] !== 32'd20)
                $display("FAIL combined: x2");
            if (dut.regfile_unit.registers[3] !== 32'd30)
                $display("FAIL combined: x3");
            if (dut.regfile_unit.registers[4] !== 32'd6)
                $display("FAIL combined: x4");
            if (dut.regfile_unit.registers[5] !== 32'd12)
                $display("FAIL combined: x5");
        end
    endtask

    task link_forwarding;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h00c000ef;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h00100a13;
            dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h00c0006f;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00008067;
            dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00100a93;

            reset_pipeline;
            repeat (40) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[1] !== 32'd4)
                $display("FAIL link: JAL link x1");
            if (dut.regfile_unit.registers[20] !== 32'd1)
                $display("FAIL link: return address");
            if (dut.regfile_unit.registers[21] !== 32'd0)
                $display("FAIL link: wrong-path instruction");

            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h01800793;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h000785e7;
            dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h00100b93;
            dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h00f59663;
            dut.if_stage_unit.instruction_memory_unit.memory[7] = 32'h00100b13;

            reset_pipeline;
            repeat (40) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[11] !== 32'd16)
                $display("FAIL link: JALR link x11");
            if (dut.regfile_unit.registers[22] !== 32'd0)
                $display("FAIL link: BNE link forwarding");
            if (dut.regfile_unit.registers[23] !== 32'd0)
                $display("FAIL link: wrong-path instruction");
        end
    endtask

    task lui_forwarding;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h123450B7;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h67808093;
            dut.if_stage_unit.instruction_memory_unit.memory[5] = 32'h12345137;
            dut.if_stage_unit.instruction_memory_unit.memory[6] = 32'h00000013;
            dut.if_stage_unit.instruction_memory_unit.memory[7] = 32'h67810113;
            dut.if_stage_unit.instruction_memory_unit.memory[11] = 32'h123451B7;
            dut.if_stage_unit.instruction_memory_unit.memory[12] = 32'h00000013;
            dut.if_stage_unit.instruction_memory_unit.memory[13] = 32'h00000013;
            dut.if_stage_unit.instruction_memory_unit.memory[14] = 32'h67818193;

            reset_pipeline;
            repeat (40) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[1] !== 32'h12345678)
                $display("FAIL LUI: distance 1");
            if (dut.regfile_unit.registers[2] !== 32'h12345678)
                $display("FAIL LUI: distance 2");
            if (dut.regfile_unit.registers[3] !== 32'h12345678)
                $display("FAIL LUI: distance 3");
        end
    endtask

    task load_use;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h06400093;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h00700113;
            dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h0000A283;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h00228333;
            dut.mem_stage_unit.data_memory_unit.memory[100] = 8'd10;

            reset_pipeline;
            repeat (10) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[1] !== 32'd100)
                $display("FAIL load-use: x1");
            if (dut.regfile_unit.registers[2] !== 32'd7)
                $display("FAIL load-use: x2");
            if (dut.regfile_unit.registers[5] !== 32'd10)
                $display("FAIL load-use: x5");
            if (dut.regfile_unit.registers[6] !== 32'd17)
                $display("FAIL load-use: x6");
        end
    endtask

    task load_store;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h06400093;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h0000A283;
            dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h0050A223;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h0040A303;
            dut.mem_stage_unit.data_memory_unit.memory[100] = 8'd10;

            reset_pipeline;
            repeat (20) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[5] !== 32'd10)
                $display("FAIL load-store: x5");
            if (dut.regfile_unit.registers[6] !== 32'd10)
                $display("FAIL load-store: x6");
        end
    endtask

    task load_store_load;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h06400093;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h0000A283;
            dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h0022A023;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h0002A303;
            dut.mem_stage_unit.data_memory_unit.memory[100] = 8'd200;
            dut.regfile_unit.registers[2] = 32'd42;

            reset_pipeline;
            repeat (20) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[5] !== 32'd200)
                $display("FAIL load-store-load: x5");
            if (dut.regfile_unit.registers[6] !== 32'd42)
                $display("FAIL load-store-load: x6");
            if (dut.mem_stage_unit.data_memory_unit.memory[200] !== 8'h2A)
                $display("FAIL load-store-load: memory[200]");
            if (dut.mem_stage_unit.data_memory_unit.memory[201] !== 8'h00)
                $display("FAIL load-store-load: memory[201]");
            if (dut.mem_stage_unit.data_memory_unit.memory[202] !== 8'h00)
                $display("FAIL load-store-load: memory[202]");
            if (dut.mem_stage_unit.data_memory_unit.memory[203] !== 8'h00)
                $display("FAIL load-store-load: memory[203]");
        end
    endtask

    task load_branch;
        begin
            clear_state;
            dut.if_stage_unit.instruction_memory_unit.memory[0] = 32'h06400093;
            dut.if_stage_unit.instruction_memory_unit.memory[1] = 32'h0000A283;
            dut.if_stage_unit.instruction_memory_unit.memory[2] = 32'h00028463;
            dut.if_stage_unit.instruction_memory_unit.memory[3] = 32'h01100313;
            dut.if_stage_unit.instruction_memory_unit.memory[4] = 32'h02A00393;
            dut.mem_stage_unit.data_memory_unit.memory[100] = 8'd10;

            reset_pipeline;
            repeat (15) begin
                @(posedge clk);
                #1;
            end

            if (dut.regfile_unit.registers[5] !== 32'd10)
                $display("FAIL load-branch: x5");
            if (dut.regfile_unit.registers[6] !== 32'd17)
                $display("FAIL load-branch: x6");
            if (dut.regfile_unit.registers[7] !== 32'd42)
                $display("FAIL load-branch: x7");
        end
    endtask

    initial begin
        clk = 0;
        combined_forwarding;
        link_forwarding;
        lui_forwarding;
        load_use;
        load_store;
        load_store_load;
        load_branch;
        $display("Merged datapath checks completed.");
        $finish;
    end

endmodule
