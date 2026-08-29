`include "imm_defs.vh"

module imm_gen_tb;
    reg [31:0] instruction;
    reg [2:0] inst_type;
    wire [31:0] immediate;

    imm_gen uut(
        .instruction(instruction),
        .inst_type(inst_type),
        .immediate(immediate)
    );

    task test_imm;

        input [31:0] test_instruction;
        input [2:0] test_inst_type;
        input [31:0] expected;

        begin
            
            instruction = test_instruction;
            inst_type = test_inst_type;

            #1;

            if(immediate === expected)
                $display("PASS");
            else begin
                $display("FAIL");
                $display("Expected %h | Generated %h", 
                    expected, immediate);
            end
        end
    endtask

    initial begin
        
        $dumpfile("imm_gen.vcd");
        $dumpvars(0, imm_gen_tb);

        // B-type immediate extraction tests

        test_imm(
            32'h80000000,
            `B,
            32'hFFFFF000
        );

        test_imm(
            32'h00000000,
            `B,
            32'h00000000
        );

        test_imm(
            32'h7E000000,
            `B,
            32'h000007E0
        );

        test_imm(
            32'h00000F00,
            `B,
            32'h0000001E
        );

        test_imm(
            32'hFE000F80,
            `B,
            32'hFFFFFFFE
        );


        // S-type immediate extraction tests

        test_imm(
            32'hFE000000,
            `S,
            32'hFFFFFFE0
        );

        test_imm(
            32'h00000F80,
            `S,
            32'h0000001F
        );

        test_imm(
            32'hF0F0F0F0,
            `S,
            32'hFFFFFF01
        );

        test_imm(
            32'h0F0F0F0F,
            `S,
            32'h000000FE
        );

        test_imm(
            32'h00000000,
            `S,
            32'h00000000
        );

        test_imm(
            32'hFFFFFFFF,
            `S,
            32'hFFFFFFFF
        );

        $finish;

    end

endmodule