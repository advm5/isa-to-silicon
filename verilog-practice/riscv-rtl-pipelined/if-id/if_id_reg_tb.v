
module if_id_reg_tb;

    reg clk;
    reg reset;
    reg enable;
    reg flush;

    reg [31:0] pc_in, pc_plus_4_in, instruction_in;

    wire [31:0] pc_out, pc_plus_4_out, instruction_out;

    if_id_reg uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .flush(flush),
        .pc_in(pc_in),
        .pc_plus_4_in(pc_plus_4_in),
        .instruction_in(instruction_in),
        .pc_out(pc_out),
        .pc_plus_4_out(pc_plus_4_out),
        .instruction_out(instruction_out)
    );

    // Clock generation: 10 time-unit period
    always #5 clk = ~clk;

    task test_if_id_reg;

        input test_reset;
        input test_enable;
        input test_flush;

        input [31:0] test_pc_in;
        input [31:0] test_pc_plus_4_in;
        input [31:0] test_instruction_in;

        input [31:0] expected_pc;
        input [31:0] expected_pc_plus_4_out;
        input [31:0] expected_instruction_out;

        begin
            // Apply inputs before the next rising edge
            @(negedge clk);

            reset = test_reset;
            enable = test_enable;
            flush = test_flush;

            pc_in = test_pc_in;
            pc_plus_4_in = test_pc_plus_4_in;
            instruction_in = test_instruction_in;

            // Wait for register update
            @(posedge clk);
            #1;

            if (pc_out === expected_pc &&
                pc_plus_4_out === expected_pc_plus_4_out &&
                instruction_out === expected_instruction_out)
                $display("PASS");
            else begin
                $display("FAIL");
                $display("PC: expected %h, got %h",
                         expected_pc, pc_out);
                $display("PC+4: expected %h, got %h",
                         expected_pc_plus_4_out, pc_plus_4_out);
                $display("Instruction: expected %h, got %h",
                         expected_instruction_out, instruction_out);
                $error();
            end
        end
    endtask

    initial begin

        clk = 0;
        reset = 0;
        enable = 0;
        flush = 0;

        pc_in = 0;
        pc_plus_4_in = 0;
        instruction_in = 0;

        $dumpfile("if_id_reg.vcd");
        $dumpvars(0, if_id_reg_tb);

        // 1. Reset
        test_if_id_reg(
            1, 0, 0,
            32'h1000, 32'h1004, 32'h00500093,
            32'h0000, 32'h0000, 32'h00000013
        );

        // 2. Normal capture: Instruction A
        test_if_id_reg(
            0, 1, 0,
            32'h1000, 32'h1004, 32'h00500093,
            32'h1000, 32'h1004, 32'h00500093
        );

        // 3. Stall: retain Instruction A
        test_if_id_reg(
            0, 0, 0,
            32'h2000, 32'h2004, 32'h01400113,
            32'h1000, 32'h1004, 32'h00500093
        );

        // 4. Flush: insert NOP
        test_if_id_reg(
            0, 0, 1,
            32'h2000, 32'h2004, 32'h01400113,
            32'h0000, 32'h0000, 32'h00000013
        );

        // 5. Normal capture resumes: Instruction B
        test_if_id_reg(
            0, 1, 0,
            32'h2000, 32'h2004, 32'h01400113,
            32'h2000, 32'h2004, 32'h01400113
        );

        // 6. Flush takes priority over enable
        test_if_id_reg(
            0, 1, 1,
            32'h3000, 32'h3004, 32'h002081B3,
            32'h0000, 32'h0000, 32'h00000013
        );

        // 7. Reset takes priority over everything
        test_if_id_reg(
            1, 1, 1,
            32'h4000, 32'h4004, 32'h002081B3,
            32'h0000, 32'h0000, 32'h00000013
        );

        $display("All IF/ID tests completed.");
        $finish;

    end

endmodule
