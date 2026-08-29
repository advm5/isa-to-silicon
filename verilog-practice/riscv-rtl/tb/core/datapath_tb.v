`include "alu_defs.vh"


module datapath_tb;

reg clk;
reg [4:0] rs1, rs2, rd;
reg [3:0] alu_cntrl;
reg write_en;
wire [31:0] alu_result;

datapath uut(
    .clk(clk),
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),
    .alu_cntrl(alu_cntrl),
    .write_en(write_en),
    .alu_result(alu_result)
);

task test_datapath;

    input [4:0] test_rs1;
    input [4:0] test_rs2;
    input [4:0] test_rd;
    input [3:0] test_cntrl;
    input test_write_en;
    input [31:0] expected;

    begin

        rs1 = test_rs1;
        rs2 = test_rs2;
        rd = test_rd;
        alu_cntrl = test_cntrl;
        write_en = test_write_en;

        #1;

        if (alu_result === expected)
            $display("PASS");
        else begin
            $display("FAIL");
            $display("Expected: %h | Got: %h",
                     expected, alu_result);
        end
    end

endtask

initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk;
        end
    end

    initial begin
        
        $dumpfile("datapath.vcd");
        $dumpvars(0, datapath_tb);

        rs1 = 0;
        rs2 = 0;
        rd = 0;
        alu_cntrl = `ALU_ADD;
        write_en = 0;

        uut.regfile_unit.registers[5] = 32'd10;
        uut.regfile_unit.registers[6] = 32'd20;

        test_datapath(
            5'd0,
            5'd6,
            5'd7,
            `ALU_ADD,
            1'b0,
            32'd20
        );

        test_datapath(
            5'd5,
            5'd0,
            5'd7,
            `ALU_ADD,
            1'b0,
            32'd10
        );

        test_datapath(
            5'd5,
            5'd6,
            5'd0,
            `ALU_ADD,
            1'b1,
            32'd30
        );
  
        rs1 = 5'd5;
        rs2 = 5'd6;
        rd = 5'd7;
        alu_cntrl = `ALU_ADD;
        write_en = 0;

        @(posedge clk);

        if (uut.regfile_unit.registers[7] !== 32'd30)
            $display("PASS");
        else
            $display("FAIL: register changed despite write_en = 0");

        write_en = 1;

        @(posedge clk);

        if (uut.regfile_unit.registers[7] === 32'd30)
            $display("PASS");
        else
            $display("FAIL: write_en = 1 | x7 = %h",
                    uut.regfile_unit.registers[7]);

        #1;

        rs1 = 5'd5;
        rs2 = 5'd6;
        rd = 5'd7;
        alu_cntrl = `ALU_ADD;
        write_en = 0;
        uut.regfile_unit.registers[7] = 32'd10;
     //   $display("A TIME=%0t x7=%d", $time, uut.regfile_unit.registers[7]);

        @(posedge clk);
     //   $display("B TIME=%0t x7=%d", $time, uut.regfile_unit.registers[7]);

        #2;

        write_en = 1;
        
        #2;

      /*  $display("C TIME=%0t write_en=%b x7=%d alu_result=%d",
         $time,
         write_en,
         uut.regfile_unit.registers[7],
         alu_result); */

        if (uut.regfile_unit.registers[7] !== 32'd30)
            $display("PASS");
        else
            $display("FAIL: register changed before clock edge");

        @(posedge clk);

        #1;

        if (uut.regfile_unit.registers[7] === 32'd30)
            $display("PASS");
        else
            $display("FAIL: write did not occur at clock edge");
        $finish;

    end
endmodule