`include "instr_defs.vh"

module data_memory_tb;

    reg clk;
    reg [31:0] address;
    reg [31:0] write_data;
    reg mem_read;
    reg mem_write;
    reg [1:0] mem_size;
    reg mem_unsigned;

    wire [31:0] read_data;

    data_memory dut(
        .clk(clk),
        .address(address),
        .write_data(write_data),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .mem_size(mem_size),
        .mem_unsigned(mem_unsigned),
        .read_data(read_data)
    );

    always #5 clk = ~clk;

    task check_read;
        input [31:0] expected;
        begin
            #1;
            if (read_data !== expected)
                $display("FAIL: Expected %h, Got %h",
                         expected, read_data);
            else
                $display("PASS: %h", read_data);
        end
    endtask

    initial begin

        clk = 0;
        address = 0;
        write_data = 0;
        mem_read = 0;
        mem_write = 0;
        mem_size = `MEM_WORD;
        mem_unsigned = 0;

        // SW: store AABBCCDD at address 0

        address = 32'd0;
        write_data = 32'hAABBCCDD;
        mem_size = `MEM_WORD;
        mem_write = 1;

        @(posedge clk);
        #1;

        mem_write = 0;

        // LW

        mem_read = 1;
        mem_size = `MEM_WORD;
        mem_unsigned = 0;

        check_read(32'hAABBCCDD);

        // LB
        // DD has MSB = 1, so sign extension expected

        mem_size = `MEM_BYTE;
        mem_unsigned = 0;

        check_read(32'hFFFFFFDD);

        // LBU

        mem_unsigned = 1;

        check_read(32'h000000DD);

        // LH
        // CC DD -> 0xCCDD
        // CC has MSB = 1, so sign extension

        address = 32'd0;
        mem_size = `MEM_HALF;
        mem_unsigned = 0;

        check_read(32'hFFFFCCDD);

        // LHU

        mem_unsigned = 1;

        check_read(32'h0000CCDD);

        // SB
        // Store 0x55 at address 4

        mem_read = 0;
        mem_write = 1;
        address = 32'd4;
        write_data = 32'h12345655;
        mem_size = `MEM_BYTE;

        @(posedge clk);
        #1;

        mem_write = 0;

        // Read it back with LBU
        mem_read = 1;
        mem_unsigned = 1;
        mem_size = `MEM_BYTE;

        check_read(32'h00000055);

        // SH
        // Store 0xABCD at address 8

        mem_read = 0;
        mem_write = 1;
        address = 32'd8;
        write_data = 32'h1234ABCD;
        mem_size = `MEM_HALF;

        @(posedge clk);
        #1;

        mem_write = 0;

        // Read back with LHU
        mem_read = 1;
        mem_unsigned = 1;
        mem_size = `MEM_HALF;

        check_read(32'h0000ABCD);

        mem_read = 0;

        $finish;

    end

endmodule