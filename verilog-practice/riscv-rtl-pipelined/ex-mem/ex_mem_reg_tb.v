module ex_mem_reg_tb;

    reg clk, reset, enable;

    reg [31:0] pc_plus_4_in, alu_result_in;
    reg [31:0] rs2_data_in, immediate_in;
    reg [4:0] rd_in;

    reg [1:0] mem_size_in;
    reg mem_unsigned_in, mem_read_in, mem_write_in;
    reg reg_write_in;
    reg [1:0] write_back_sel_in;

    wire [31:0] pc_plus_4_out, alu_result_out;
    wire [31:0] rs2_data_out, immediate_out;
    wire [4:0] rd_out;

    wire [1:0] mem_size_out;
    wire mem_unsigned_out, mem_read_out, mem_write_out;
    wire reg_write_out;
    wire [1:0] write_back_sel_out;

    integer errors = 0;

    ex_mem_reg uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),

        .pc_plus_4_in(pc_plus_4_in),
        .alu_result_in(alu_result_in),
        .rs2_data_in(rs2_data_in),
        .immediate_in(immediate_in),
        .rd_in(rd_in),

        .mem_size_in(mem_size_in),
        .mem_unsigned_in(mem_unsigned_in),
        .mem_read_in(mem_read_in),
        .mem_write_in(mem_write_in),
        .reg_write_in(reg_write_in),
        .write_back_sel_in(write_back_sel_in),

        .pc_plus_4_out(pc_plus_4_out),
        .alu_result_out(alu_result_out),
        .rs2_data_out(rs2_data_out),
        .immediate_out(immediate_out),
        .rd_out(rd_out),

        .mem_size_out(mem_size_out),
        .mem_unsigned_out(mem_unsigned_out),
        .mem_read_out(mem_read_out),
        .mem_write_out(mem_write_out),
        .reg_write_out(reg_write_out),
        .write_back_sel_out(write_back_sel_out)
    );

    always #5 clk = ~clk;

    task check_outputs;
    input [31:0] expected_pc_plus_4;
    input [31:0] expected_alu_result;
    input [31:0] expected_rs2_data;
    input [31:0] expected_immediate;
    input [4:0] expected_rd;
    input [1:0] expected_mem_size;
    input expected_mem_unsigned;
    input expected_mem_read;
    input expected_mem_write;
    input expected_reg_write;
    input [1:0] expected_write_back_sel;

    begin
        if (pc_plus_4_out !== expected_pc_plus_4) begin
            $display("FAIL: pc_plus_4_out expected %h, got %h",
                     expected_pc_plus_4, pc_plus_4_out);
            errors = errors + 1;
        end

        if (alu_result_out !== expected_alu_result) begin
            $display("FAIL: alu_result_out expected %h, got %h",
                     expected_alu_result, alu_result_out);
            errors = errors + 1;
        end

        if (rs2_data_out !== expected_rs2_data) begin
            $display("FAIL: rs2_data_out expected %h, got %h",
                     expected_rs2_data, rs2_data_out);
            errors = errors + 1;
        end

        if (immediate_out !== expected_immediate) begin
            $display("FAIL: immediate_out expected %h, got %h",
                     expected_immediate, immediate_out);
            errors = errors + 1;
        end

        if (rd_out !== expected_rd) begin
            $display("FAIL: rd_out expected %d, got %d",
                     expected_rd, rd_out);
            errors = errors + 1;
        end

        if (mem_size_out !== expected_mem_size) begin
            $display("FAIL: mem_size_out expected %b, got %b",
                     expected_mem_size, mem_size_out);
            errors = errors + 1;
        end

        if (mem_unsigned_out !== expected_mem_unsigned) begin
            $display("FAIL: mem_unsigned_out expected %b, got %b",
                     expected_mem_unsigned, mem_unsigned_out);
            errors = errors + 1;
        end

        if (mem_read_out !== expected_mem_read) begin
            $display("FAIL: mem_read_out expected %b, got %b",
                     expected_mem_read, mem_read_out);
            errors = errors + 1;
        end

        if (mem_write_out !== expected_mem_write) begin
            $display("FAIL: mem_write_out expected %b, got %b",
                     expected_mem_write, mem_write_out);
            errors = errors + 1;
        end

        if (reg_write_out !== expected_reg_write) begin
            $display("FAIL: reg_write_out expected %b, got %b",
                     expected_reg_write, reg_write_out);
            errors = errors + 1;
        end

        if (write_back_sel_out !== expected_write_back_sel) begin
            $display("FAIL: write_back_sel_out expected %b, got %b",
                     expected_write_back_sel, write_back_sel_out);
            errors = errors + 1;
        end
    end
endtask

    initial begin
        clk = 0;
        reset = 1;
        enable = 0;

        pc_plus_4_in = 32'h104;
        alu_result_in = 32'h200;
        rs2_data_in = 32'hABCD;
        immediate_in = 32'h1234;
        rd_in = 5'd7;

        mem_size_in = 2'b10;
        mem_unsigned_in = 0;
        mem_read_in = 1;
        mem_write_in = 0;
        reg_write_in = 1;
        write_back_sel_in = 2'b01;

        // Reset
        @(posedge clk);
        #1;
        check_outputs(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

        // Capture
        reset = 0;
        enable = 1;
        @(posedge clk);
        #1;
        check_outputs(
            32'h104, 32'h200, 32'hABCD, 32'h1234, 5'd7,
            2'b10, 0, 1, 0, 1, 2'b01
        );

        // Hold: change inputs, disable capture
        enable = 0;
        pc_plus_4_in = 32'h888;
        alu_result_in = 32'h999;
        rs2_data_in = 32'h777;
        immediate_in = 32'h666;
        rd_in = 5'd20;
        mem_read_in = 0;
        mem_write_in = 1;
        reg_write_in = 0;
        write_back_sel_in = 2'b11;

        @(posedge clk);
        #1;
        check_outputs(
            32'h104, 32'h200, 32'hABCD, 32'h1234, 5'd7,
            2'b10, 0, 1, 0, 1, 2'b01
        );

        if (errors == 0)
            $display("EX/MEM register test PASSED.");
        else
            $display("EX/MEM register test FAILED: %0d mismatches.", errors);

        $finish;
    end

endmodule