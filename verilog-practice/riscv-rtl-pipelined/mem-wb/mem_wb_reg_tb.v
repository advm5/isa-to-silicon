
module mem_wb_reg_tb;

    reg clk;
    reg reset;
    reg enable;

    reg [31:0] mem_read_data_in;
    reg [31:0] alu_result_in;
    reg [31:0] pc_plus_4_in;
    reg [31:0] immediate_in;
    reg [4:0] rd_in;

    reg reg_write_in;
    reg [1:0] write_back_sel_in;

    wire [31:0] mem_read_data_out;
    wire [31:0] alu_result_out;
    wire [31:0] pc_plus_4_out;
    wire [31:0] immediate_out;
    wire [4:0] rd_out;

    wire reg_write_out;
    wire [1:0] write_back_sel_out;

    integer errors = 0;

    mem_wb_reg uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),

        .mem_read_data_in(mem_read_data_in),
        .alu_result_in(alu_result_in),
        .pc_plus_4_in(pc_plus_4_in),
        .immediate_in(immediate_in),
        .rd_in(rd_in),

        .reg_write_in(reg_write_in),
        .write_back_sel_in(write_back_sel_in),

        .mem_read_data_out(mem_read_data_out),
        .alu_result_out(alu_result_out),
        .pc_plus_4_out(pc_plus_4_out),
        .immediate_out(immediate_out),
        .rd_out(rd_out),

        .reg_write_out(reg_write_out),
        .write_back_sel_out(write_back_sel_out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 0;
        enable = 0;

        mem_read_data_in = 32'h8765_4321;
        alu_result_in = 32'h12345678;
        pc_plus_4_in = 32'h00000104;
        immediate_in = 32'h00001234;
        rd_in = 5'd7;

        reg_write_in = 1'b1;
        write_back_sel_in = 2'b01;

        // Resey

        reset = 1;
        @(posedge clk);
        #1;

        if (mem_read_data_out !== 32'b0) begin
            $display("FAIL: mem_read_data_out not cleared");
            errors = errors + 1;
        end

        if (alu_result_out !== 32'b0) begin
            $display("FAIL: alu_result_out not cleared");
            errors = errors + 1;
        end

        if (pc_plus_4_out !== 32'b0) begin
            $display("FAIL: pc_plus_4_out not cleared");
            errors = errors + 1;
        end

        if (immediate_out !== 32'b0) begin
            $display("FAIL: immediate_out not cleared");
            errors = errors + 1;
        end

        if (rd_out !== 5'b0) begin
            $display("FAIL: rd_out not cleared");
            errors = errors + 1;
        end

        if (reg_write_out !== 1'b0) begin
            $display("FAIL: reg_write_out not cleared");
            errors = errors + 1;
        end

        if (write_back_sel_out !== 2'b0) begin
            $display("FAIL: write_back_sel_out not cleared");
            errors = errors + 1;
        end


        // Capture

        reset = 0;
        enable = 1;

        @(posedge clk);
        #1;

        if (mem_read_data_out !== 32'h8765_4321) begin
            $display("FAIL: mem_read_data_out expected 8765_4321, got %h",
                     mem_read_data_out);
            errors = errors + 1;
        end

        if (alu_result_out !== 32'h12345678) begin
            $display("FAIL: alu_result_out expected 12345678, got %h",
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

        // Hold

        enable = 0;

        mem_read_data_in = 32'hAAAAAAAA;
        alu_result_in = 32'hBBBBBBBB;
        pc_plus_4_in = 32'hCCCCCCCC;
        immediate_in = 32'hDDDDDDDD;
        rd_in = 5'd15;

        reg_write_in = 1'b0;
        write_back_sel_in = 2'b11;

        @(posedge clk);
        #1;

        if (mem_read_data_out !== 32'h8765_4321) begin
            $display("FAIL: mem_read_data_out did not hold");
            errors = errors + 1;
        end

        if (alu_result_out !== 32'h12345678) begin
            $display("FAIL: alu_result_out did not hold");
            errors = errors + 1;
        end

        if (pc_plus_4_out !== 32'h00000104) begin
            $display("FAIL: pc_plus_4_out did not hold");
            errors = errors + 1;
        end

        if (immediate_out !== 32'h00001234) begin
            $display("FAIL: immediate_out did not hold");
            errors = errors + 1;
        end

        if (rd_out !== 5'd7) begin
            $display("FAIL: rd_out did not hold");
            errors = errors + 1;
        end

        if (reg_write_out !== 1'b1) begin
            $display("FAIL: reg_write_out did not hold");
            errors = errors + 1;
        end

        if (write_back_sel_out !== 2'b01) begin
            $display("FAIL: write_back_sel_out did not hold");
            errors = errors + 1;
        end


        if (errors == 0)
            $display("MEM/WB register test PASSED.");
        else
            $display("MEM/WB register test FAILED: %0d errors", errors);

        $finish;
    end

endmodule
