`include "alu_defs.vh"

module datapath_tb;

reg clk;
reg [31:0] instruction;
wire [31:0] alu_result;

datapath uut(
    .clk(clk),
    .instruction(instruction),
    .alu_result(alu_result)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

task test_instruction;

    input [31:0] test_instruction;
    input [31:0] expected_alu;

    begin
        instruction = test_instruction;

        #1;

        if (alu_result === expected_alu)
            $display("PASS");
        else begin
            $display("FAIL");
            $display("Instruction: %h | Expected: %h | Got: %h",
                     test_instruction, expected_alu, alu_result);
        end
    end

endtask

initial begin

    $dumpfile("datapath.vcd");
    $dumpvars(0, datapath_tb);

    instruction = 32'b0;

    uut.regfile_unit.registers[5] = 32'd10;
    uut.regfile_unit.registers[6] = 32'd20;

    test_instruction(
        32'h006283B3,
        32'd30
    );

    test_instruction(
        32'h00528393,
        32'd15
    );


    test_instruction(
        32'h0062A433,
        32'd1
    );

    instruction = 32'h006283B3;

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[7] === 32'd30)
        $display("PASS");
    else
        $display("FAIL: x7 = %h", uut.regfile_unit.registers[7]);

    instruction = 32'h006283B3;

    uut.regfile_unit.registers[7] = 32'd10;

    @(negedge clk);

    if (uut.regfile_unit.registers[7] !== 32'd10)
        $display("FAIL: register changed before clock edge");
    else
        $display("PASS");

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[7] === 32'd30)
        $display("PASS");
    else
        $display("FAIL: write did not occur at clock edge");

    $finish;

end

endmodule