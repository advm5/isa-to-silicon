module invalid_tb;

    reg clk;
    reg reset;

    wire [31:0] alu_result;

    datapath uut(
        .clk(clk),
        .reset(reset),
        .alu_result(alu_result)
    );

    `include "tb_common.vh"

    initial begin
        clk = 0;
        reset = 1;

        #1;

        // Give the instruction a known architectural state to
        // make sure the invalid instruction does not modify it.
        uut.regfile_unit.registers[1] = 32'd123;

        // 0x00000000 is guaranteed to be an illegal instruction.
        write_instr(32'd0, 32'h00000000);

        // Reset the PC on an actual rising edge.
        @(posedge clk);
        #1;
        reset = 0;

        // Execute the invalid instruction.
        @(posedge clk);
        #1;

        // Current trap-less implementation must not write a register.
        check_reg(5'd1, 32'd123);

        // Current safe-default control behavior advances the PC.
        if (uut.pc !== 32'd4)
            $display("FAIL: invalid instruction expected PC = 4, got %h",
                     uut.pc);
        else
            $display("PASS: invalid instruction advanced PC to 4");

        $finish;
    end

    always #5 clk = ~clk;

endmodule