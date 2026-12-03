module mem_stage_tb;

    reg clk;

    reg [31:0] alu_result;
    reg [31:0] rs2_data;
    reg [31:0] pc_plus_4;
    reg [31:0] immediate;
    reg [4:0] rd;

    reg [1:0] mem_size;
    reg mem_unsigned, mem_read, mem_write;

    reg reg_write;
    reg [1:0] write_back_sel;

    wire [31:0] mem_read_data;

    wire [31:0] alu_result_out;
    wire [31:0] pc_plus_4_out;
    wire [31:0] immediate_out;
    wire [4:0] rd_out;

    wire reg_write_out;
    wire [1:0] write_back_sel_out;

    integer errors = 0;

    mem_stage uut (
        .clk(clk),

        .alu_result(alu_result),
        .rs2_data(rs2_data),
        .pc_plus_4(pc_plus_4),
        .immediate(immediate),
        .rd(rd),

        .mem_size(mem_size),
        .mem_unsigned(mem_unsigned),
        .mem_read(mem_read),
        .mem_write(mem_write),

        .reg_write(reg_write),
        .write_back_sel(write_back_sel),

        .mem_read_data(mem_read_data),

        .alu_result_out(alu_result_out),
        .pc_plus_4_out(pc_plus_4_out),
        .immediate_out(immediate_out),
        .rd_out(rd_out),

        .reg_write_out(reg_write_out),
        .write_back_sel_out(write_back_sel_out)
    );

    always #5 clk = ~clk;

    task check_metadata;
        begin
            if (alu_result_out !== 32'h00000020) begin
                $display("FAIL: alu_result_out expected 00000020, got %h",
                         alu_result_out);
                errors = errors + 1;
            end

            if (pc_plus_4_out !== 32'h00000104) begin
                $display("FAIL: pc_plus_4_out expected 00000104, got %h",
                         pc_plus_4_out);
                errors = errors + 1;
            end

            if (immediate_out !== 32'h00001234) begin
                $display("FAIL: immediate_out expected 00001234, got %h",
                         immediate_out);
                errors = errors + 1;
            end

            if (rd_out !== 5'd7) begin
                $display("FAIL: rd_out expected 7, got %d", rd_out);
                errors = errors + 1;
            end

            if (reg_write_out !== 1'b1) begin
                $display("FAIL: reg_write_out expected 1, got %b",
                         reg_write_out);
                errors = errors + 1;
            end

            if (write_back_sel_out !== 2'b01) begin
                $display("FAIL: write_back_sel_out expected 01, got %b",
                         write_back_sel_out);
                errors = errors + 1;
            end
        end
    endtask


    initial begin
        clk = 0;

        alu_result = 32'h00000020;
        rs2_data = 32'h1234_5678;
        pc_plus_4 = 32'h00000104;
        immediate = 32'h00001234;
        rd = 5'd7;

        mem_size = 2'b10;
        mem_unsigned = 0;
        mem_read = 0;
        mem_write = 0;

        reg_write = 1;
        write_back_sel = 2'b01;

        #1;
        check_metadata;

        //Memory Write
        mem_write = 1;

        @(posedge clk);
        #1;

        mem_write = 0;

        // Memory Read
        mem_read = 1;

        #1;

        if (mem_read_data !== 32'h1234_5678) begin
            $display("FAIL: mem_read_data expected 1234_5678, got %h",
                     mem_read_data);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("MEM stage integration test PASSED.");
        else
            $display("MEM stage integration test FAILED: %0d errors", errors);

        $finish;
    end

endmodule