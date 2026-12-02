module if_stage_tb;

    reg clk;
    reg reset;
    reg [31:0] redirect_addr;
    reg redirect_enable;
    wire [31:0] instruction;
    wire [31:0] pc;
    wire [31:0] pc_plus_4;

    if_stage uut(
        .clk(clk),
        .reset(reset),
        .redirect_addr(redirect_addr),
        .redirect_enable(redirect_enable),
        .instruction(instruction),
        .pc(pc),
        .pc_plus_4(pc_plus_4)
    );

    always #5 clk = ~clk;

    task check_if_stage;
        input [31:0] expected_pc;
        input [31:0] expected_instruction;
        begin
            if(pc === expected_pc && 
                pc_plus_4 === expected_pc + 32'd4 
                && instruction === expected_instruction)
                begin
                    $display("PASS: PC= %h, PC+4= %h, INST= %h",
                    pc, pc_plus_4, instruction);

                end
            else begin
                $display("FAIL");
                $display("Expected PC: %h | Got: %h",
                         expected_pc, pc);
                $display("Expected PC+4: %h | Got: %h",
                         expected_pc + 32'd4, pc_plus_4);
                $display("Expected Instruction: %h | Got: %h",
                         expected_instruction, instruction);
                $fatal(1);
            end
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        redirect_addr = 0;
        redirect_enable = 0;


        uut.instruction_memory_unit.memory[0] = 32'h00500093;
        uut.instruction_memory_unit.memory[1] = 32'h00A00113;
        uut.instruction_memory_unit.memory[2] = 32'h002081B3;
        uut.instruction_memory_unit.memory[3] = 32'h00302023;
        uut.instruction_memory_unit.memory[4] = 32'h00700193;
        uut.instruction_memory_unit.memory[5] = 32'h00B00213;

        $dumpfile("if/if_stage.vcd");
        $dumpvars(0, if_stage_tb);


        @(posedge clk);
        #1;
        check_if_stage(32'h00000000, 32'h00500093);

        @(negedge clk);
        reset = 0;

        @(posedge clk);
        #1;
        check_if_stage(32'h00000004, 32'h00A00113);


        @(posedge clk);
        #1;
        check_if_stage(32'h00000008, 32'h002081B3);

        @(negedge clk);
        redirect_enable = 1;
        redirect_addr = 32'h00000010;

        @(posedge clk);
        #1;
        check_if_stage(32'h00000010, 32'h00700193);

        @(negedge clk);
        redirect_enable = 0;

        @(posedge clk);
        #1;
        check_if_stage(32'h00000014, 32'h00B00213);

        $display("All IF STAGE testrs completed.");
        $finish;

    end
endmodule