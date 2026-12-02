
module id_ex_reg_tb;

    reg clk, reset, enable, flush;

    reg [31:0] pc_in, pc_plus_4_in;
    reg [4:0] rd_in, rs1_in, rs2_in;
    reg [31:0] rs1_data_in, rs2_data_in;
    reg [31:0] immediate_in;

    reg [1:0] mem_size_in;
    reg mem_unsigned_in, mem_read_in, mem_write_in;
    reg reg_write_in;

    reg alu_a_sel_in, alu_b_sel_in;
    reg [3:0] alu_cntrl_in;

    reg [1:0] pc_sel_in;
    reg [2:0] branch_cntrl_in;
    reg [1:0] write_back_sel_in;

    wire [31:0] pc_out, pc_plus_4_out;
    wire [4:0] rd_out, rs1_out, rs2_out;
    wire [31:0] rs1_data_out, rs2_data_out;
    wire [31:0] immediate_out;

    wire [1:0] mem_size_out;
    wire mem_unsigned_out, mem_read_out, mem_write_out;
    wire reg_write_out;

    wire alu_a_sel_out, alu_b_sel_out;
    wire [3:0] alu_cntrl_out;

    wire [1:0] pc_sel_out;
    wire [2:0] branch_cntrl_out;
    wire [1:0] write_back_sel_out;


    id_ex_reg uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .flush(flush),

        .pc_in(pc_in),
        .pc_plus_4_in(pc_plus_4_in),

        .rd_in(rd_in),
        .rs1_in(rs1_in),
        .rs2_in(rs2_in),

        .rs1_data_in(rs1_data_in),
        .rs2_data_in(rs2_data_in),

        .immediate_in(immediate_in),

        .mem_size_in(mem_size_in),
        .mem_unsigned_in(mem_unsigned_in),
        .mem_read_in(mem_read_in),
        .mem_write_in(mem_write_in),

        .reg_write_in(reg_write_in),

        .alu_a_sel_in(alu_a_sel_in),
        .alu_b_sel_in(alu_b_sel_in),
        .alu_cntrl_in(alu_cntrl_in),

        .pc_sel_in(pc_sel_in),
        .branch_cntrl_in(branch_cntrl_in),

        .write_back_sel_in(write_back_sel_in),

        .pc_out(pc_out),
        .pc_plus_4_out(pc_plus_4_out),

        .rd_out(rd_out),
        .rs1_out(rs1_out),
        .rs2_out(rs2_out),

        .rs1_data_out(rs1_data_out),
        .rs2_data_out(rs2_data_out),

        .immediate_out(immediate_out),

        .mem_size_out(mem_size_out),
        .mem_unsigned_out(mem_unsigned_out),
        .mem_read_out(mem_read_out),
        .mem_write_out(mem_write_out),

        .reg_write_out(reg_write_out),

        .alu_a_sel_out(alu_a_sel_out),
        .alu_b_sel_out(alu_b_sel_out),
        .alu_cntrl_out(alu_cntrl_out),

        .pc_sel_out(pc_sel_out),
        .branch_cntrl_out(branch_cntrl_out),

        .write_back_sel_out(write_back_sel_out)
    );


    always #5 clk = ~clk;


    task check_capture;
        begin
            if (pc_out !== pc_in) $display("FAIL: pc");
            // // else $display("PASS: pc");

            if (pc_plus_4_out !== pc_plus_4_in) $display("FAIL: pc_plus_4");
            // // else $display("PASS: pc_plus_4");

            if (rd_out !== rd_in) $display("FAIL: rd");
            // // else $display("PASS: rd");

            if (rs1_out !== rs1_in) $display("FAIL: rs1");
            // // else $display("PASS: rs1");

            if (rs2_out !== rs2_in) $display("FAIL: rs2");
            // // else $display("PASS: rs2");

            if (rs1_data_out !== rs1_data_in) $display("FAIL: rs1_data");
            // // else $display("PASS: rs1_data");

            if (rs2_data_out !== rs2_data_in) $display("FAIL: rs2_data");
            // // else $display("PASS: rs2_data");

            if (immediate_out !== immediate_in) $display("FAIL: immediate");
            // // else $display("PASS: immediate");

            if (mem_size_out !== mem_size_in) $display("FAIL: mem_size");
            // // else $display("PASS: mem_size");

            if (mem_unsigned_out !== mem_unsigned_in) $display("FAIL: mem_unsigned");
            // // else $display("PASS: mem_unsigned");

            if (mem_read_out !== mem_read_in) $display("FAIL: mem_read");
            // // else $display("PASS: mem_read");

            if (mem_write_out !== mem_write_in) $display("FAIL: mem_write");
            // // else $display("PASS: mem_write");

            if (reg_write_out !== reg_write_in) $display("FAIL: reg_write");
            // // else $display("PASS: reg_write");

            if (alu_a_sel_out !== alu_a_sel_in) $display("FAIL: alu_a_sel");
            // // else $display("PASS: alu_a_sel");

            if (alu_b_sel_out !== alu_b_sel_in) $display("FAIL: alu_b_sel");
            // // else $display("PASS: alu_b_sel");

            if (alu_cntrl_out !== alu_cntrl_in) $display("FAIL: alu_cntrl");
            // // else $display("PASS: alu_cntrl");

            if (pc_sel_out !== pc_sel_in) $display("FAIL: pc_sel");
            // // else $display("PASS: pc_sel");

            if (branch_cntrl_out !== branch_cntrl_in) $display("FAIL: branch_cntrl");
            // // else $display("PASS: branch_cntrl");

            if (write_back_sel_out !== write_back_sel_in) $display("FAIL: write_back_sel");
            // // else $display("PASS: write_back_sel");
        end
    endtask


    task check_cleared;
        begin
            if (pc_out !== 0) $display("FAIL: pc not cleared");
            if (pc_plus_4_out !== 0) $display("FAIL: pc_plus_4 not cleared");

            if (rd_out !== 0) $display("FAIL: rd not cleared");
            if (rs1_out !== 0) $display("FAIL: rs1 not cleared");
            if (rs2_out !== 0) $display("FAIL: rs2 not cleared");

            if (rs1_data_out !== 0) $display("FAIL: rs1_data not cleared");
            if (rs2_data_out !== 0) $display("FAIL: rs2_data not cleared");

            if (immediate_out !== 0) $display("FAIL: immediate not cleared");

            if (mem_size_out !== 0) $display("FAIL: mem_size not cleared");
            if (mem_unsigned_out !== 0) $display("FAIL: mem_unsigned not cleared");
            if (mem_read_out !== 0) $display("FAIL: mem_read not cleared");
            if (mem_write_out !== 0) $display("FAIL: mem_write not cleared");

            if (reg_write_out !== 0) $display("FAIL: reg_write not cleared");

            if (alu_a_sel_out !== 0) $display("FAIL: alu_a_sel not cleared");
            if (alu_b_sel_out !== 0) $display("FAIL: alu_b_sel not cleared");
            if (alu_cntrl_out !== 0) $display("FAIL: alu_cntrl not cleared");

            if (pc_sel_out !== 0) $display("FAIL: pc_sel not cleared");
            if (branch_cntrl_out !== 0) $display("FAIL: branch_cntrl not cleared");

            if (write_back_sel_out !== 0) $display("FAIL: write_back_sel not cleared");

            $display("Checked all outputs for clearing");
        end
    endtask


    initial begin

        clk = 0;
        reset = 0;
        enable = 0;
        flush = 0;

        // Assign recognisable values to every input.

        pc_in = 32'h1000_0000;
        pc_plus_4_in = 32'h1000_0004;

        rd_in = 5'd10;
        rs1_in = 5'd11;
        rs2_in = 5'd12;

        rs1_data_in = 32'hAAAA_1111;
        rs2_data_in = 32'hBBBB_2222;

        immediate_in = 32'h0000_1234;

        mem_size_in = 2'b10;
        mem_unsigned_in = 1;
        mem_read_in = 1;
        mem_write_in = 0;

        reg_write_in = 1;

        alu_a_sel_in = 1;
        alu_b_sel_in = 0;
        alu_cntrl_in = 4'b1010;

        pc_sel_in = 2'b01;
        branch_cntrl_in = 3'b110;

        write_back_sel_in = 2'b10;


        // TEST 1: RESET

        reset = 1;
        enable = 1;

        @(posedge clk);
        #1;

        check_cleared();


        // TEST 2: CAPTURE

        @(negedge clk);
        reset = 0;

        @(posedge clk);
        #1;

        check_capture();


        // TEST 3: HOLD

        
        // TEST 3: HOLD

        @(negedge clk);
        enable = 0;

        // Change ALL inputs while the register is disabled.

        pc_in = 32'h1122_3344;
        pc_plus_4_in = 32'h3344_5566;

        rd_in = 5'd1;
        rs1_in = 5'd2;
        rs2_in = 5'd3;

        rs1_data_in = 32'h1111_1111;
        rs2_data_in = 32'h2222_2222;

        immediate_in = 32'hFFFF_FFFF;

        mem_size_in = 2'b00;
        mem_unsigned_in = 0;
        mem_read_in = 0;
        mem_write_in = 1;

        reg_write_in = 0;

        alu_a_sel_in = 0;
        alu_b_sel_in = 1;
        alu_cntrl_in = 4'b0101;

        pc_sel_in = 2'b11;
        branch_cntrl_in = 3'b001;

        write_back_sel_in = 2'b01;


        @(posedge clk);
        #1;

        // Every output should retain its ORIGINAL captured value.

        if (pc_out !== 32'h1000_0000) $display("FAIL: pc did not hold");
        // else $display("PASS: pc holds");

        if (pc_plus_4_out !== 32'h1000_0004) $display("FAIL: pc_plus_4 did not hold");
        // else $display("PASS: pc_plus_4 holds");

        if (rd_out !== 5'd10) $display("FAIL: rd did not hold");
        // else $display("PASS: rd holds");

        if (rs1_out !== 5'd11) $display("FAIL: rs1 did not hold");
        // else $display("PASS: rs1 holds");

        if (rs2_out !== 5'd12) $display("FAIL: rs2 did not hold");
        // else $display("PASS: rs2 holds");

        if (rs1_data_out !== 32'hAAAA_1111) $display("FAIL: rs1_data did not hold");
        // else $display("PASS: rs1_data holds");

        if (rs2_data_out !== 32'hBBBB_2222) $display("FAIL: rs2_data did not hold");
        // else $display("PASS: rs2_data holds");

        if (immediate_out !== 32'h0000_1234) $display("FAIL: immediate did not hold");
        // else $display("PASS: immediate holds");

        if (mem_size_out !== 2'b10) $display("FAIL: mem_size did not hold");
        // else $display("PASS: mem_size holds");

        if (mem_unsigned_out !== 1'b1) $display("FAIL: mem_unsigned did not hold");
        // else $display("PASS: mem_unsigned holds");

        if (mem_read_out !== 1'b1) $display("FAIL: mem_read did not hold");
        // else $display("PASS: mem_read holds");

        if (mem_write_out !== 1'b0) $display("FAIL: mem_write did not hold");
        // else $display("PASS: mem_write holds");

        if (reg_write_out !== 1'b1) $display("FAIL: reg_write did not hold");
        // else $display("PASS: reg_write holds");

        if (alu_a_sel_out !== 1'b1) $display("FAIL: alu_a_sel did not hold");
        // else $display("PASS: alu_a_sel holds");

        if (alu_b_sel_out !== 1'b0) $display("FAIL: alu_b_sel did not hold");
        // else $display("PASS: alu_b_sel holds");

        if (alu_cntrl_out !== 4'b1010) $display("FAIL: alu_cntrl did not hold");
        // else $display("PASS: alu_cntrl holds");

        if (pc_sel_out !== 2'b01) $display("FAIL: pc_sel did not hold");
        // else $display("PASS: pc_sel holds");

        if (branch_cntrl_out !== 3'b110) $display("FAIL: branch_cntrl did not hold");
        // else $display("PASS: branch_cntrl holds");

        if (write_back_sel_out !== 2'b10) $display("FAIL: write_back_sel did not hold");
        // else $display("PASS: write_back_sel holds");



        // TEST 4: FLUSH

        @(negedge clk);
        flush = 1;
        enable = 1;

        @(posedge clk);
        #1;

        check_cleared();


        // TEST 5: CAPTURE AFTER FLUSH

        @(negedge clk);
        flush = 0;

        @(posedge clk);
        #1;

        check_capture();


        $display("ID/EX register testbench completed.");
        $finish;

    end

endmodule
