module datapath_tb;

reg clk;
reg reset;
wire [31:0] alu_result;

datapath uut(
    .clk(clk),
    .reset(reset),
    .alu_result(alu_result)
);

function [31:0] make_jal;
    input [20:0] imm;
    input [4:0] rd;

    begin
        make_jal = {
            imm[20],
            imm[10:1],
            imm[11],
            imm[19:12],
            rd,
            `OP_JAL
        };
    end
endfunction

function [31:0] make_jalr;
    input [11:0] imm;
    input [4:0] rs1;
    input [4:0] rd;

    begin
        make_jalr = {
            imm,
            rs1,
            3'b000,
            rd,
            `OP_JALR
        };
    end
endfunction

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    $dumpfile("datapath.vcd");
    $dumpvars(0, datapath_tb);

    uut.regfile_unit.registers[5] = 32'd10;
    uut.regfile_unit.registers[6] = 32'd20;

    uut.instruction_memory_unit.memory[0] = 32'h006283B3;
    uut.instruction_memory_unit.memory[1] = 32'h00528393;
    uut.instruction_memory_unit.memory[2] = 32'h0062A433;

    reset = 1'b1;

    @(posedge clk);
    @(posedge clk);
    #1;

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

    uut.instruction_memory_unit.memory[3] = 32'h0020A023; 
    uut.instruction_memory_unit.memory[4] = 32'h0000A183; 
    uut.instruction_memory_unit.memory[5] = 32'h00008203; 
    uut.instruction_memory_unit.memory[6] = 32'h0000C283; 
    uut.instruction_memory_unit.memory[7] = 32'h00009303; 
    uut.instruction_memory_unit.memory[8] = 32'h0000D383; 
    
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

    uut.instruction_memory_unit.memory[9]  = 32'h0020A823; 
    uut.instruction_memory_unit.memory[10] = 32'h01008203; 
    uut.instruction_memory_unit.memory[11] = 32'h0100C283; 
    uut.instruction_memory_unit.memory[12] = 32'h01009303; 
    uut.instruction_memory_unit.memory[13] = 32'h0100D383; 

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

    uut.instruction_memory_unit.memory[14] = 32'h00208463;
    uut.instruction_memory_unit.memory[15] = 32'h00100513; 
    uut.instruction_memory_unit.memory[16] = 32'h00200513; 
    uut.instruction_memory_unit.memory[17] = 32'h00209463;
    uut.instruction_memory_unit.memory[18] = 32'h00300513; 
    uut.instruction_memory_unit.memory[19] = 32'h00400513; 
    uut.instruction_memory_unit.memory[20] = 32'h0020C463;
    uut.instruction_memory_unit.memory[21] = 32'h00500513; 
    uut.instruction_memory_unit.memory[22] = 32'h00600513; 
    uut.instruction_memory_unit.memory[23] = 32'h0020D463;
    uut.instruction_memory_unit.memory[24] = 32'h00700513; 
    uut.instruction_memory_unit.memory[25] = 32'h00800513; 
    uut.instruction_memory_unit.memory[26] = 32'h0020C463;
    uut.instruction_memory_unit.memory[27] = 32'h00900513; 
    uut.instruction_memory_unit.memory[28] = 32'h00A00513; 
    uut.instruction_memory_unit.memory[29] = 32'h0020E463;
    uut.instruction_memory_unit.memory[30] = 32'h00B00513; 
    uut.instruction_memory_unit.memory[31] = 32'h00C00513; 
    uut.instruction_memory_unit.memory[32] = 32'h0020D463;

    uut.instruction_memory_unit.memory[33] = 32'h00D00513; 
    uut.instruction_memory_unit.memory[34] = 32'h00E00513; 

    uut.instruction_memory_unit.memory[35] = 32'h0020F463;

    uut.instruction_memory_unit.memory[36] = 32'h00F00513; 
    uut.instruction_memory_unit.memory[37] = 32'h01000513; 
    
    uut.instruction_memory_unit.memory[38] = {20'h12345, 5'd8, `OP_LUI};
    uut.instruction_memory_unit.memory[39] = {20'h00001, 5'd9, `OP_AUIPC};

    uut.instruction_memory_unit.memory[40] = make_jal(21'd12, 5'd10);
    uut.instruction_memory_unit.memory[41] = {12'd999, 5'd10, 3'b000, 5'd10, `OP_I};
    uut.instruction_memory_unit.memory[42] = {12'd888, 5'd10, 3'b000, 5'd10, `OP_I};
    uut.instruction_memory_unit.memory[43] = {12'd777, 5'd0, 3'b000, 5'd13, `OP_I};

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

    $finish;
            
end

endmodule