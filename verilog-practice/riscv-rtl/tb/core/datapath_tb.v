module datapath_tb;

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
    forever #5 clk = ~clk;
end

initial begin

    $dumpfile("datapath.vcd");
    $dumpvars(0, datapath_tb);

    uut.regfile_unit.registers[5] = 32'd10;
    uut.regfile_unit.registers[6] = 32'd20;

    write_instr(32'd0, 32'h006283B3);
    write_instr(32'd4, 32'h00528393);
    write_instr(32'd8, 32'h0062A433);

    reset = 1'b1;

    @(posedge clk);
    @(posedge clk);
    #1;

    if (uut.pc === 32'd0)
        $display("PASS: Reset sets PC to 0");
    else
        $display("FAIL: Reset sets PC to 0 | PC = %h", uut.pc);

    reset = 1'b0;

    #1;

    if (alu_result === 32'd30)
        $display("PASS");
    else begin
        $display("FAIL");
        $display("Instruction: %h | Expected: %h | Got: %h",
                 uut.instruction, 32'd30, alu_result);
    end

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

    if (alu_result === 32'd15)
        $display("PASS");
    else begin
        $display("FAIL");
        $display("Instruction: %h | Expected: %h | Got: %h",
                 uut.instruction, 32'd15, alu_result);
    end

    @(posedge clk);
    #1;

    if (alu_result === 32'd1)
        $display("PASS");
    else begin
        $display("FAIL");
        $display("Instruction: %h | Expected: %h | Got: %h",
                 uut.instruction, 32'd1, alu_result);
    end

    if (uut.regfile_unit.registers[7] === 32'd15)
        $display("PASS");
    else
        $display("FAIL: x7 = %h", uut.regfile_unit.registers[7]);
    
    uut.regfile_unit.registers[1] = 32'd0;
    uut.regfile_unit.registers[2] = 32'h12345678;

    write_instr(32'd12, 32'h0020A023); 
    write_instr(32'd16, 32'h0000A183); 
    write_instr(32'd20, 32'h00008203); 
    write_instr(32'd24, 32'h0000C283); 
    write_instr(32'd28, 32'h00009303); 
    write_instr(32'd32, 32'h0000D383); 
    
    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.data_memory_unit.memory[0] === 8'h78 &&
        uut.data_memory_unit.memory[1] === 8'h56 &&
        uut.data_memory_unit.memory[2] === 8'h34 &&
        uut.data_memory_unit.memory[3] === 8'h12)
        $display("PASS: SW");
    else
        $display("FAIL: SW");

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[3] === 32'h12345678)
        $display("PASS: LW");
    else
        $display("FAIL: LW | x3 = %h",
                 uut.regfile_unit.registers[3]);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[4] === 32'h00000078)
        $display("PASS: LB");
    else
        $display("FAIL: LB | x4 = %h",
                 uut.regfile_unit.registers[4]);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[5] === 32'h00000078)
        $display("PASS: LBU");
    else
        $display("FAIL: LBU | x5 = %h",
                 uut.regfile_unit.registers[5]);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[6] === 32'h00005678)
        $display("PASS: LH");
    else
        $display("FAIL: LH | x6 = %h",
                 uut.regfile_unit.registers[6]);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[7] === 32'h00005678)
        $display("PASS: LHU");
    else
        $display("FAIL: LHU | x7 = %h",
                 uut.regfile_unit.registers[7]);

    uut.regfile_unit.registers[1] = 32'd16;
    uut.regfile_unit.registers[2] = 32'h00008080;

    write_instr(32'd36, 32'h0020A823); 
    write_instr(32'd40, 32'h01008203); 
    write_instr(32'd44, 32'h0100C283); 
    write_instr(32'd48, 32'h01009303); 
    write_instr(32'd52, 32'h0100D383); 

    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.data_memory_unit.memory[32] !== 8'h80 ||
        uut.data_memory_unit.memory[33] !== 8'h80 ||
        uut.data_memory_unit.memory[34] !== 8'h00 ||
        uut.data_memory_unit.memory[35] !== 8'h00)
        $display("FAIL: SW sign-extension test data");
    else
        $display("PASS: SW sign-extension test data");

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[4] === 32'hFFFFFF80)
        $display("PASS: LB sign extension");
    else
        $display("FAIL: LB sign extension | x4 = %h",
                 uut.regfile_unit.registers[4]);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[5] === 32'h00000080)
        $display("PASS: LBU zero extension");
    else
        $display("FAIL: LBU zero extension | x5 = %h",
                 uut.regfile_unit.registers[5]);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[6] === 32'hFFFF8080)
        $display("PASS: LH sign extension");
    else
        $display("FAIL: LH sign extension | x6 = %h",
                 uut.regfile_unit.registers[6]);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[7] === 32'h00008080)
        $display("PASS: LHU zero extension");
    else
        $display("FAIL: LHU zero extension | x7 = %h",
                 uut.regfile_unit.registers[7]);

    uut.regfile_unit.registers[1] = 32'd10;
    uut.regfile_unit.registers[2] = 32'd10;

    write_instr(32'd56, 32'h00208463);
    write_instr(32'd60, 32'h00100513); 
    write_instr(32'd64, 32'h00200513); 
    write_instr(32'd68, 32'h00209463);
    write_instr(32'd72, 32'h00300513); 
    write_instr(32'd76, 32'h00400513); 
    write_instr(32'd80, 32'h0020C463);
    write_instr(32'd84, 32'h00500513); 
    write_instr(32'd88, 32'h00600513); 
    write_instr(32'd92, 32'h0020D463);
    write_instr(32'd96, 32'h00700513); 
    write_instr(32'd100, 32'h00800513); 
    write_instr(32'd104, 32'h0020C463);
    write_instr(32'd108, 32'h00900513); 
    write_instr(32'd112, 32'h00A00513); 
    write_instr(32'd116, 32'h0020E463);
    write_instr(32'd120, 32'h00B00513); 
    write_instr(32'd124, 32'h00C00513); 
    write_instr(32'd128, 32'h0020D463);

    write_instr(32'd132, 32'h00D00513); 
    write_instr(32'd136, 32'h00E00513); 

    write_instr(32'd140, 32'h0020F463);

    write_instr(32'd144, 32'h00F00513); 
    write_instr(32'd148, 32'h01000513); 
    
    write_instr(32'd152, {20'h12345, 5'd8, `OP_LUI});
    write_instr(32'd156, {20'h00001, 5'd9, `OP_AUIPC});

    write_instr(32'd160, make_jal(21'd12, 5'd10));
    write_instr(32'd164, {12'd999, 5'd10, 3'b000, 5'd10, `OP_I});
    write_instr(32'd168, {12'd888, 5'd10, 3'b000, 5'd10, `OP_I});
    write_instr(32'd172, {12'd777, 5'd0, 3'b000, 5'd13, `OP_I});

    @(posedge clk);
    #1;

    if (uut.pc === 32'd64)
        $display("PASS: BEQ taken");
    else
        $display("FAIL: BEQ taken | PC = %h", uut.pc);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd2)
        $display("PASS: BEQ target executed");
    else
        $display("FAIL: BEQ target | x10 = %h",
                uut.regfile_unit.registers[10]);

    @(posedge clk);
    #1;

    if (uut.pc === 32'd72)
        $display("PASS: BNE not taken");
    else
        $display("FAIL: BNE not taken | PC = %h", uut.pc);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd3)
        $display("PASS: BNE sequential path");
    else
        $display("FAIL: BNE sequential path | x10 = %h",
                uut.regfile_unit.registers[10]);
    
    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.pc === 32'd84)
        $display("PASS: BLT not taken");
    else
        $display("FAIL: BLT not taken | PC = %h", uut.pc);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd5)
        $display("PASS: BLT sequential path");
    else
        $display("FAIL: BLT sequential path | x10 = %h",
                uut.regfile_unit.registers[10]);

    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.pc === 32'd100)
        $display("PASS: BGE taken");
    else
        $display("FAIL: BGE taken | PC = %h", uut.pc);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd8)
        $display("PASS: BGE target executed");
    else
        $display("FAIL: BGE target | x10 = %h",
                uut.regfile_unit.registers[10]);

    uut.regfile_unit.registers[1] = 32'hFFFFFFFF;
    uut.regfile_unit.registers[2] = 32'h00000001;

    @(posedge clk);
    #1;

    if (uut.pc === 32'd112)
        $display("PASS: BLT signed taken");
    else
        $display("FAIL: BLT signed taken | PC = %h", uut.pc);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd10)
        $display("PASS: BLT signed target");
    else
        $display("FAIL: BLT signed target | x10 = %h",
                uut.regfile_unit.registers[10]);

    @(posedge clk);
    #1;

    if (uut.pc === 32'd120)
        $display("PASS: BLTU not taken");
    else
        $display("FAIL: BLTU not taken | PC = %h", uut.pc);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd11)
        $display("PASS: BLTU sequential path");
    else
        $display("FAIL: BLTU sequential path | x10 = %h",
                uut.regfile_unit.registers[10]);

    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.pc === 32'd132)
        $display("PASS: BGE signed not taken");
    else
        $display("FAIL: BGE signed not taken | PC = %h", uut.pc);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd13)
        $display("PASS: BGE signed sequential path");
    else
        $display("FAIL: BGE signed sequential path | x10 = %h",
                uut.regfile_unit.registers[10]);

    @(posedge clk);
    #1;

    @(posedge clk);
    #1;

    if (uut.pc === 32'd148)
        $display("PASS: BGEU taken");
    else
        $display("FAIL: BGEU taken | PC = %h", uut.pc);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[10] === 32'd16)
        $display("PASS: BGEU target");
    else
        $display("FAIL: BGEU target | x10 = %h",
                uut.regfile_unit.registers[10]);

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[8] !== 32'h12345000)
        $display("FAIL: LUI");
    else
        $display("PASS: LUI");

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[9] !== 32'h0000109C)
        $display("FAIL: AUIPC | x9 = %h | expected 0000109C",
            uut.regfile_unit.registers[9]);
    else
        $display("PASS: AUIPC");


    // $display("---- JAL STATE ----");
    // $display("PC  = %0d", uut.pc);
    // $display("x10 = %0d", uut.regfile_unit.registers[10]);
    // $display("x11 = %0d", uut.regfile_unit.registers[11]);
    // $display("x12 = %0d", uut.regfile_unit.registers[12]);
    // $display("x13 = %0d", uut.regfile_unit.registers[13]);
    // $display("Instruction = %h", uut.instruction);
    // $display("-------------------");
    @(posedge clk);
    #1;

    // $display("---- AFTER TARGET CLOCK ----");
    // $display("PC  = %0d", uut.pc);
    // $display("x10 = %0d", uut.regfile_unit.registers[10]);
    // $display("x11 = %0d", uut.regfile_unit.registers[11]);
    // $display("x12 = %0d", uut.regfile_unit.registers[12]);
    // $display("x13 = %0d", uut.regfile_unit.registers[13]);
    // $display("Instruction = %h", uut.instruction);
    // $display("----------------------------");

    if (uut.pc !== 32'd172)
        $display("FAIL: JAL target | PC = %0d | expected 172",
                uut.pc);
    else
        $display("PASS: JAL target");

    if (uut.regfile_unit.registers[10] !== 32'd164)
        $display("FAIL: JAL link | x10 = %0d | expected 164",
                uut.regfile_unit.registers[10]);
    else
        $display("PASS: JAL link");

    if (uut.regfile_unit.registers[10] !== 32'd164)
        $display("FAIL: JAL skipped instructions");
    else
        $display("PASS: JAL skipped instructions");

    @(posedge clk);
    #1;

    if (uut.regfile_unit.registers[13] !== 32'd777)
        $display("FAIL: JAL target instruction");
    else
        $display("PASS: JAL target instruction");

    @(posedge clk);
    #1;

    // R-type test operands

    uut.pc = 32'd200;
    uut.regfile_unit.registers[1] = 32'h0000000F;
    uut.regfile_unit.registers[2] = 32'h00000003;
    uut.regfile_unit.registers[3] = 32'h80000000;
    uut.regfile_unit.registers[4] = 32'hFFFFFFFF;

    // ADD
    write_instr(32'd200, make_r(7'b0000000, 5'd2, 5'd1, 3'b000, 5'd5));

    // SUB
    write_instr(32'd204, make_r(7'b0100000, 5'd2, 5'd1, 3'b000, 5'd6));

    // AND
    write_instr(32'd208, make_r(7'b0000000, 5'd2, 5'd1, 3'b111, 5'd7));

    // OR
    write_instr(32'd212, make_r(7'b0000000, 5'd2, 5'd1, 3'b110, 5'd8));

    // XOR
    write_instr(32'd216, make_r(7'b0000000, 5'd2, 5'd1, 3'b100, 5'd9));

    // SLL
    write_instr(32'd220, make_r(7'b0000000, 5'd2, 5'd1, 3'b001, 5'd10));

    // SRL
    write_instr(32'd224, make_r(7'b0000000, 5'd2, 5'd1, 3'b101, 5'd11));

    // SRA
    write_instr(32'd228, make_r(7'b0100000, 5'd2, 5'd3, 3'b101, 5'd12));

    // SLT signed
    write_instr(32'd232, make_r(7'b0000000, 5'd4, 5'd3, 3'b010, 5'd13));

    // SLTU unsigned
    write_instr(32'd236, make_r(7'b0000000, 5'd4, 5'd3, 3'b011, 5'd14));

    uut.pc = 32'd200;

    // ADD
    @(posedge clk);
    #1;
    check_reg(5, 32'h00000012);

    // SUB
    @(posedge clk);
    #1;
    check_reg(6, 32'h0000000C);

    // AND
    @(posedge clk);
    #1;
    check_reg(7, 32'h00000003);

    // OR
    @(posedge clk);
    #1;
    check_reg(8, 32'h0000000F);

    // XOR
    @(posedge clk);
    #1;
    check_reg(9, 32'h0000000C);

    // SLL
    @(posedge clk);
    #1;
    check_reg(10, 32'h00000078);

    // SRL
    @(posedge clk);
    #1;
    check_reg(11, 32'h00000001);

    // SRA
    @(posedge clk);
    #1;
    check_reg(12, 32'hF0000000);

    // SLT
    @(posedge clk);
    #1;
    check_reg(13, 32'h00000001);

    // SLTU
    @(posedge clk);
    #1;
    check_reg(14, 32'h00000001);

    uut.regfile_unit.registers[1] = 32'h00000001;
    uut.regfile_unit.registers[2] = 32'd32;

    write_instr(32'd240, make_r(7'b0000000, 5'd2, 5'd1, 3'b001, 5'd15));


    uut.pc = 32'd240;  // memory[60]
    @(posedge clk);
    #1;
    
    check_reg(15, 32'h00000001);




    // Test operands
    uut.regfile_unit.registers[1] = 32'h0000000F;
    uut.regfile_unit.registers[3] = 32'h80000000;

    // ADDI x5, x1, -3
    // 15 + (-3) = 12
    write_instr(32'd256, make_i(12'hFFD, 5'd1, 3'b000, 5'd5));

    // SLTI x6, x3, -1
    // -2147483648 < -1 -> 1
    write_instr(32'd260, make_i(12'hFFF, 5'd3, 3'b010, 5'd6));

    // SLTIU x7, x3, -1
    // 0x80000000 < 0xFFFFFFFF unsigned -> 1
    write_instr(32'd264, make_i(12'hFFF, 5'd3, 3'b011, 5'd7));

    // ANDI x8, x1, 6
    // 0x0F & 0x06 = 0x06
    write_instr(32'd268, make_i(12'h006, 5'd1, 3'b111, 5'd8));

    // ORI x9, x1, 0x30
    // 0x0F | 0x30 = 0x3F
    write_instr(32'd272, make_i(12'h030, 5'd1, 3'b110, 5'd9));

    // XORI x10, x1, 0xFF
    // 0x0F ^ 0xFF = 0xF0
    write_instr(32'd276, make_i(12'h0FF, 5'd1, 3'b100, 5'd10));

    // SLLI x11, x1, 3
    // 0x0F << 3 = 0x78
    write_instr(32'd280, make_i(12'h003, 5'd1, 3'b001, 5'd11));

    // SRLI x12, x1, 3
    // 0x0F >> 3 = 0x01
    write_instr(32'd284, make_i(12'h003, 5'd1, 3'b101, 5'd12));

    // SRAI x13, x3, 3
    // 0x80000000 >>> 3 = 0xF0000000
    // imm[11:5] = 0100000 identifies SRAI
    write_instr(32'd288, make_i(12'h403, 5'd3, 3'b101, 5'd13));

    // Start at memory[64] = PC 256
    uut.pc = 32'd256;

    // ADDI
    @(posedge clk);
    #1;
    check_reg(5, 32'h0000000C);

    // SLTI
    @(posedge clk);
    #1;
    check_reg(6, 32'h00000001);

    // SLTIU
    @(posedge clk);
    #1;
    check_reg(7, 32'h00000001);

    // ANDI
    @(posedge clk);
    #1;
    check_reg(8, 32'h00000006);

    // ORI
    @(posedge clk);
    #1;
    check_reg(9, 32'h0000003F);

    // XORI
    @(posedge clk);
    #1;
    check_reg(10, 32'h000000F0);

    // SLLI
    @(posedge clk);
    #1;
    check_reg(11, 32'h00000078);

    // SRLI
    @(posedge clk);
    #1;
    check_reg(12, 32'h00000001);

    // SRAI
    @(posedge clk);
    #1;
    check_reg(13, 32'hF0000000);

    // =========================================
    // JALR VERIFICATION
    // =========================================

    // -------------------------------------------------
    // Target instruction
    //
    // memory[64] = PC 0x100
    //
    // ADDI x6, x0, 1234
    //
    // Both JALR tests below will jump here.
    // -------------------------------------------------
    write_instr(32'd256, make_i(12'd1234, 5'd0, 3'b000, 5'd6));


    // =================================================
    // TEST 1
    // JALR bit-0 clearing + link address
    // =================================================

    // x1 = 0x101
    uut.regfile_unit.registers[1] = 32'h00000101;

    // Initialize x7 so we can verify that the instruction
    // immediately after JALR was NOT executed.
    uut.regfile_unit.registers[7] = 32'd0;

    // -------------------------------------------------
    // PC = 320
    //
    // JALR x5, 0(x1)
    //
    // x1      = 0x101
    // imm     = 0
    // raw     = 0x101
    // target  = 0x100   <- bit 0 cleared
    // link    = PC + 4 = 324
    // -------------------------------------------------
    write_instr(32'd320, make_jalr(12'd0, 5'd1, 5'd5));

    // This instruction should be skipped.
    //
    // memory[81] = PC 324
    //
    // ADDI x7, x0, 999
    //
    // If JALR failed to jump, x7 would become 999.
    write_instr(32'd324, make_i(12'd999, 5'd0, 3'b000, 5'd7));

    // Start execution at memory[80]
    uut.pc = 32'd320;

    // Execute JALR
    @(posedge clk);
    #1;

    // -------------------------------------------------
    // Check 1: link address
    // -------------------------------------------------
    check_reg(5, 32'd324);

    // -------------------------------------------------
    // Check 2: JALR target
    //
    // 0x101 & ~1 = 0x100
    // -------------------------------------------------
    if (uut.pc !== 32'h00000100)
        $display("FAIL: JALR bit-0 clearing / target. Expected PC = 00000100, got %h",
                 uut.pc);
    else
        $display("PASS: JALR bit-0 clearing / target");

    // -------------------------------------------------
    // Execute target instruction at PC 0x100
    // -------------------------------------------------
    @(posedge clk);
    #1;

    // Target instruction should execute
    check_reg(6, 32'd1234);

    // -------------------------------------------------
    // Sequential instruction at PC 324 must NOT execute
    // -------------------------------------------------
    check_reg(7, 32'd0);


    // =================================================
    // TEST 2
    // JALR signed immediate + link address
    // =================================================

    // x2 = 0x120
    uut.regfile_unit.registers[2] = 32'h00000120;

    // -------------------------------------------------
    // PC = 328
    //
    // JALR x8, -32(x2)
    //
    // x2      = 0x120
    // imm     = -32 = 0xFE0
    //
    // target = 0x120 + (-0x20)
    //        = 0x100
    //
    // link   = 328 + 4
    //        = 332
    // -------------------------------------------------
    write_instr(32'd328, make_jalr(12'hFE0, 5'd2, 5'd8));

    // Start execution at memory[82]
    uut.pc = 32'd328;

    // Execute JALR
    @(posedge clk);
    #1;

    // -------------------------------------------------
    // Check signed immediate target
    // -------------------------------------------------
    if (uut.pc !== 32'h00000100)
        $display("FAIL: JALR signed immediate. Expected PC = 00000100, got %h",
                 uut.pc);
    else
        $display("PASS: JALR signed immediate");

    check_reg(8, 32'd332);

    @(posedge clk);
    #1;

    check_reg(6, 32'd1234);

    $display("JALR TESTS COMPLETE");



    // MIXED RV32I TEST

    // -------------------------------------------------
    // Program:
    //
    // 360: ADDI x1, x0, 16
    // 364: ADDI x2, x0, 5
    // 368: ADD  x3, x1, x2
    // 372: SW   x3, 0(x1)
    // 376: LW   x4, 0(x1)
    // 380: BEQ  x3, x4, +8
    // 384: ADDI x5, x0, 999     <- should be skipped
    // 388: ADDI x5, x0, 123
    // 392: JAL  x6, +8
    // 396: ADDI x7, x0, 999     <- should be skipped
    // 400: ADDI x8, x0, 888
    //
    // Final expected:
    //
    // x1 = 16
    // x2 = 5
    // x3 = 21
    // memory[16..19] = 21
    // x4 = 21
    // x5 = 123
    // x6 = 396
    // x7 = 0
    // x8 = 888
    // -------------------------------------------------


    // -------------------------------------------------
    // Initialize registers used by the test
    // -------------------------------------------------

    uut.regfile_unit.registers[1] = 32'd0;
    uut.regfile_unit.registers[2] = 32'd0;
    uut.regfile_unit.registers[3] = 32'd0;
    uut.regfile_unit.registers[4] = 32'd0;
    uut.regfile_unit.registers[5] = 32'd0;
    uut.regfile_unit.registers[6] = 32'd0;
    uut.regfile_unit.registers[7] = 32'd0;
    uut.regfile_unit.registers[8] = 32'd0;


    // -------------------------------------------------
    // Program instructions
    //
    // memory[90] = PC 360
    // -------------------------------------------------

    // ADDI x1, x0, 16
    write_instr(32'd360, make_i(12'd16, 5'd0, 3'b000, 5'd1));

    // ADDI x2, x0, 5
    write_instr(32'd364, make_i(12'd5, 5'd0, 3'b000, 5'd2));

    // ADD x3, x1, x2
    write_instr(32'd368, make_r(7'b0000000, 5'd2, 5'd1, 3'b000, 5'd3));

    // SW x3, 0(x1)
    write_instr(32'd372, 32'h0030A023);

    // LW x4, 0(x1)
    write_instr(32'd376, 32'h0000A203);

    // BEQ x3, x4, +8
    //
    // If x3 == x4:
    //
    // PC 380 + 8 = PC 388
    //
    // Therefore memory[96] is skipped.
    write_instr(32'd380, 32'h00418463);

    // This must be skipped by BEQ.
    //
    // ADDI x5, x0, 999
    write_instr(32'd384, make_i(12'd999, 5'd0, 3'b000, 5'd5));

    // ADDI x5, x0, 123
    write_instr(32'd388, make_i(12'd123, 5'd0, 3'b000, 5'd5));

    // JAL x6, +8
    //
    // PC 392 + 8 = PC 400
    //
    // memory[99] is skipped.
    //
    // x6 gets PC + 4 = 396.
    write_instr(32'd392, make_jal(21'd8, 5'd6));

    // This must be skipped by JAL.
    //
    // ADDI x7, x0, 999
    write_instr(32'd396, make_i(12'd999, 5'd0, 3'b000, 5'd7));

    // ADDI x8, x0, 888
    write_instr(32'd400, make_i(12'd888, 5'd0, 3'b000, 5'd8));


    // -------------------------------------------------
    // Start program
    // -------------------------------------------------

    uut.pc = 32'd360;


    // =================================================
    // 1. ADDI x1, x0, 16
    // =================================================

    @(posedge clk);
    #1;

    check_reg(1, 32'd16);


    // =================================================
    // 2. ADDI x2, x0, 5
    // =================================================

    @(posedge clk);
    #1;

    check_reg(2, 32'd5);


    // =================================================
    // 3. ADD x3, x1, x2
    // =================================================

    @(posedge clk);
    #1;

    check_reg(3, 32'd21);


    // =================================================
    // 4. SW x3, 0(x1)
    // =================================================

    @(posedge clk);
    #1;

    // 21 = 0x00000015
    //
    // Little-endian:
    //
    // memory[16] = 15
    // memory[17] = 00
    // memory[18] = 00
    // memory[19] = 00

    if (uut.data_memory_unit.memory[16] !== 8'h15 ||
        uut.data_memory_unit.memory[17] !== 8'h00 ||
        uut.data_memory_unit.memory[18] !== 8'h00 ||
        uut.data_memory_unit.memory[19] !== 8'h00)
        $display("FAIL: Mixed test SW");
    else
        $display("PASS: Mixed test SW");


    // =================================================
    // 5. LW x4, 0(x1)
    // =================================================

    @(posedge clk);
    #1;

    check_reg(4, 32'd21);


    // =================================================
    // 6. BEQ x3, x4, +8
    // =================================================

    @(posedge clk);
    #1;

    // Branch should be taken:
    //
    // 380 + 8 = 388
    //
    // memory[97]

    if (uut.pc !== 32'd388)
        $display("FAIL: Mixed test BEQ target. Expected PC = 388, got %d",
                 uut.pc);
    else
        $display("PASS: Mixed test BEQ");


    // =================================================
    // 7. ADDI x5, x0, 123
    //
    // The previous instruction at memory[96]
    // must have been skipped.
    // =================================================

    @(posedge clk);
    #1;

    check_reg(5, 32'd123);


    // =================================================
    // 8. JAL x6, +8
    // =================================================

    @(posedge clk);
    #1;

    // JAL is at PC 392.
    //
    // Target:
    //
    // 392 + 8 = 400
    //
    // Link:
    //
    // 392 + 4 = 396

    if (uut.pc !== 32'd400)
        $display("FAIL: Mixed test JAL target. Expected PC = 400, got %d",
                 uut.pc);
    else
        $display("PASS: Mixed test JAL target");

    check_reg(6, 32'd396);


    // =================================================
    // 9. ADDI x8, x0, 888
    //
    // memory[99] must be skipped.
    // =================================================

    @(posedge clk);
    #1;

    check_reg(8, 32'd888);

    // x7 must remain zero because
    // ADDI x7, x0, 999 was skipped.
    check_reg(7, 32'd0);


    // =================================================
    // FINAL RESULT CHECKS
    // =================================================

    check_reg(1, 32'd16);
    check_reg(2, 32'd5);
    check_reg(3, 32'd21);
    check_reg(4, 32'd21);
    check_reg(5, 32'd123);
    check_reg(6, 32'd396);
    check_reg(7, 32'd0);
    check_reg(8, 32'd888);

    $display("MIXED TEST COMPLETE");

    $finish;
            
end

endmodule