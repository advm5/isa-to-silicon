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

                // Misaligned accesses
        // The current byte-addressable memory implementation
        // permits misaligned loads and stores.

        // Store individual bytes at addresses 16-20.
        mem_read = 0;
        mem_write = 1;
        mem_size = `MEM_BYTE;

        address = 32'd16;
        write_data = 32'h00000011;
        @(posedge clk);
        #1;

        address = 32'd17;
        write_data = 32'h00000022;
        @(posedge clk);
        #1;

        address = 32'd18;
        write_data = 32'h00000033;
        @(posedge clk);
        #1;

        address = 32'd19;
        write_data = 32'h00000044;
        @(posedge clk);
        #1;

        address = 32'd20;
        write_data = 32'h00000055;
        @(posedge clk);
        #1;

        mem_write = 0;
        mem_read = 1;
        mem_unsigned = 1;

        // Misaligned LW at address 17.
        // Reads bytes 17,18,19,20 -> 55 44 33 22.
        address = 32'd17;
        mem_size = `MEM_WORD;

        check_read(32'h55443322);

        // Misaligned LH at address 17.
        // Reads bytes 17,18 -> 33 22.
        address = 32'd17;
        mem_size = `MEM_HALF;

        check_read(32'h00003322);

        // Misaligned SH at address 17.
        mem_read = 0;
        mem_write = 1;
        address = 32'd17;
        write_data = 32'h0000AABB;
        mem_size = `MEM_HALF;

        @(posedge clk);
        #1;

        mem_write = 0;
        mem_read = 1;
        mem_unsigned = 1;

        check_read(32'h0000AABB);

                // Memory boundary coverage
        // Valid byte-address range: 0x00000000 - 0x00000FFF

        // LW at the last valid word-aligned address: 0xFFC
        mem_read = 0;
        mem_write = 1;
        mem_size = `MEM_WORD;
        address = 32'h00000FFC;
        write_data = 32'h11223344;

        @(posedge clk);
        #1;

        mem_write = 0;
        mem_read = 1;
        mem_unsigned = 0;

        check_read(32'h11223344);

        // SH at the last valid halfword-aligned address: 0xFFE
        mem_read = 0;
        mem_write = 1;
        mem_size = `MEM_HALF;
        address = 32'h00000FFE;
        write_data = 32'hAABBCCDD;

        @(posedge clk);
        #1;

        mem_write = 0;
        mem_read = 1;
        mem_unsigned = 1;

        check_read(32'h0000CCDD);

        // LB at the final byte address: 0xFFF
        mem_read = 0;
        mem_write = 1;
        mem_size = `MEM_BYTE;
        address = 32'h00000FFF;
        write_data = 32'h0000007E;

        @(posedge clk);
        #1;

        mem_write = 0;
        mem_read = 1;
        mem_unsigned = 1;

        check_read(32'h0000007E);

        // SB at the final byte address: 0xFFF
        mem_read = 0;
        mem_write = 1;
        mem_size = `MEM_BYTE;
        address = 32'h00000FFF;
        write_data = 32'h000000A5;

        @(posedge clk);
        #1;

        mem_write = 0;
        mem_read = 1;
        mem_unsigned = 1;

        check_read(32'h000000A5);


        $finish;

    end

endmodule