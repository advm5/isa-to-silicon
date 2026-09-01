`include "instr_defs.vh"

module instr_decoder_tb;

    reg [31:0] instruction;

    wire [4:0] rd, rs1, rs2;
    wire [6:0] opcode;
    wire [2:0] funct3;
    wire [6:0] funct7;
    // wire [3:0] fm;
    // wire [3:0] pred;
    // wire [3:0] succ;
    wire [2:0] inst_type;
    wire [5:0] inst_id;

    reg failed;

    instr_decoder uut(
        .instruction(instruction),
        .rd(rd),
        .rs1(rs1),
        .rs2(rs2),
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        // .fm(fm),
        // .pred(pred),
        // .succ(succ),
        .inst_type(inst_type),
        .inst_id(inst_id)
    );

    task test_instr_decoder;

        input [31:0] test_instruction;

        input [4:0] expected_rd, expected_rs1, expected_rs2;
        input [6:0] expected_opcode;
        input [2:0] expected_funct3;
        input [6:0] expected_funct7;
        // input [3:0] expected_fm;
        // input [3:0] expected_pred;
        // input [3:0] expected_succ;
        input [2:0] expected_inst_type;

        begin
            
            instruction = test_instruction;

            #1;

            if(rd !== expected_rd) begin
                $display("FAIL: Expected rd %d | Decoded rd %d", 
                    expected_rd, rd);
                failed = 1;
            end

            if(rs1 !== expected_rs1) begin
                $display("FAIL: Expected rs1 %d | Decoded rs1 %d", 
                    expected_rs1, rs1);
                failed = 1;
            end

            if(rs2 !== expected_rs2) begin
                $display("FAIL: Expected rs2 %d | Decoded rs2 %d", 
                    expected_rs2, rs2);
                failed = 1;
            end

            if(opcode !== expected_opcode) begin
                $display("FAIL: Expected opcode %d | Decoded opcode %d", 
                    expected_opcode, opcode);
                failed = 1;
            end

            if(funct3 !== expected_funct3) begin
                $display("FAIL: Expected funct3 %d | Decoded funct3 %d", 
                    expected_funct3, funct3);
                failed = 1;
            end

            if(funct7 !== expected_funct7) begin
                $display("FAIL: Expected funct7 %d | Decoded funct7 %d", 
                    expected_funct7, funct7);
                failed = 1;
            end

            if(inst_type !== expected_inst_type) begin
                $display("FAIL: Expected inst_type %d | Decoded inst_type %d", 
                    expected_inst_type, inst_type);
                failed = 1;
            end

            #1;

            // if(opcode == `OP_FENCE)
            //     if(fm != expected_fm)
            //         $display("Expected fm %b | Decoded fm %b",
            //             fm, expected_fm);
            //     if(pred != expected_pred)
            //         $display("Expected pred %b | Decoded pred %b",
            //             pred, expected_pred);
            //     if(succ != expected_succ)
            //         $display("Expected succ %b | Decoded succ %b",
            //             succ, expected_succ);

            if(!failed)
                $display("PASS");

        end
    endtask

    task test_inst_id;

        input [31:0] test_instruction;
        input [5:0] expected_inst_id;

        begin

            instruction = test_instruction;

            #1;

            if(inst_id !== expected_inst_id) begin
                $display("FAIL: instruction=%h | funct7=%b | funct3=%b | Expected inst_id %b | Decoded inst_id %b",
                    test_instruction, test_instruction[31:25], test_instruction[14:12],
                    expected_inst_id, inst_id);

            end
            else
                $display("PASS");

            #1;         
        end        
    endtask

    initial begin
        $dumpfile("instr_decoder.vcd");
        $dumpvars(0, instr_decoder_tb);

        failed = 0;

    // Instruction Extraction and 
    // Type Identification Tests

        test_instr_decoder(
            32'b1010101_01010_00101_110_10100_0110011,
            5'd20, 5'd5, 5'd10,
            `OP_R, 3'b110, 7'b1010101, `R
        );

        test_instr_decoder(
            32'b0101010_10101_01010_101_10101_0110011,
            5'b10101, 5'b01010, 5'b10101,
            `OP_R, 3'b101, 7'b0101010, `R
        );

        test_instr_decoder(
            32'b1111001_00110_10001_011_01110_0010011,
            5'b01110, 5'b10001, 5'b00110,
            `OP_I, 3'b011, 7'b1111001, `I
        );

        test_instr_decoder(
            32'b0011010_11001_01101_010_10011_0000011,
            5'b10011, 5'b01101, 5'b11001,
            `OP_LOAD, 3'b010, 7'b0011010, `I
        );

        test_instr_decoder(
            32'b1010110_00111_11000_001_10110_0100011,
            5'b10110, 5'b11000, 5'b00111,
            `OP_STORE, 3'b001, 7'b1010110, `S
        );

        test_instr_decoder(
            32'b1100101_10010_01101_110_01001_1100011,
            5'b01001, 5'b01101, 5'b10010,
            `OP_BRANCH, 3'b110, 7'b1100101, `B
        );

        test_instr_decoder(
            32'b1011100_10101_01010_011_11100_0110111,
            5'b11100, 5'b01010, 5'b10101,
            `OP_LUI, 3'b011, 7'b1011100, `U
        );

        test_instr_decoder(
            32'b0110011_10001_00110_100_01010_0010111,
            5'b01010, 5'b00110, 5'b10001,
            `OP_AUIPC, 3'b100, 7'b0110011, `U
        );

        test_instr_decoder(
            32'b1001100_01110_10101_001_11011_1101111,
            5'b11011, 5'b10101, 5'b01110,
            `OP_JAL, 3'b001, 7'b1001100, `J
        );

        test_instr_decoder(
            32'b0100111_11000_10011_010_00101_1100111,
            5'b00101, 5'b10011, 5'b11000,
            `OP_JALR, 3'b010, 7'b0100111, `I
        );

    // Instruction Id Identification Tests

        // OP_R-type

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b000, 5'd1, `OP_R},
            `INST_ADD
        );

         test_inst_id(
            {7'b0100000, 5'd10, 5'd5, 3'b000, 5'd1, `OP_R},
            `INST_SUB
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b001, 5'd1, `OP_R},
            `INST_SLL
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b010, 5'd1, `OP_R},
            `INST_SLT
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b011, 5'd1, `OP_R},
            `INST_SLTU
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b100, 5'd1, `OP_R},
            `INST_XOR
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b101, 5'd1, `OP_R},
            `INST_SRL
        );

        test_inst_id(
            {7'b0100000, 5'd10, 5'd5, 3'b101, 5'd1, `OP_R},
            `INST_SRA
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b110, 5'd1, `OP_R},
            `INST_OR
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b111, 5'd1, `OP_R},
            `INST_AND
        );

        test_inst_id(
            {7'b0000001, 5'd10, 5'd5, 3'b000, 5'd1, `OP_R},
            `INST_INVALID
        );

        test_inst_id(
            {7'b0100000, 5'd10, 5'd5, 3'b001, 5'd1, `OP_R},
            `INST_INVALID
        );

        test_inst_id(
            {7'b0000001, 5'd10, 5'd5, 3'b101, 5'd1, `OP_R},
            `INST_INVALID
        );

        // OP_I-type

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b000, 5'd10, `OP_I},
            `INST_ADDI
        );

        test_inst_id(
            {7'b0000000, 5'd5, 5'd5, 3'b001, 5'd10, `OP_I},
            `INST_SLLI
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b010, 5'd10, `OP_I},
            `INST_SLTI
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b011, 5'd10, `OP_I},
            `INST_SLTIU
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b100, 5'd10, `OP_I},
            `INST_XORI
        );

        test_inst_id(
            {7'b0000000, 5'b00101, 5'd5, 3'b101, 5'd10, `OP_I},
            `INST_SRLI
        );

        test_inst_id(
            {7'b0100000, 5'b00101, 5'd5, 3'b101, 5'd10, `OP_I},
            `INST_SRAI
        );

        test_inst_id(
            {7'b0010000, 5'b00101, 5'd5, 3'b101, 5'd10, `OP_I},
            `INST_INVALID
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b110, 5'd10, `OP_I},
            `INST_ORI
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b111, 5'd10, `OP_I},
            `INST_ANDI
        );

        test_inst_id(
            {7'b0010000, 5'b00101, 5'd5, 3'b001, 5'd10, `OP_I},
            `INST_INVALID
        );

        // OP_LOAD-type Instructions

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b000, 5'd10, `OP_LOAD},
            `INST_LB
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b001, 5'd10, `OP_LOAD},
            `INST_LH
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b010, 5'd10, `OP_LOAD},
            `INST_LW
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b100, 5'd10, `OP_LOAD},
            `INST_LBU
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b101, 5'd10, `OP_LOAD},
            `INST_LHU
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b011, 5'd10, `OP_LOAD},
            `INST_INVALID
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b110, 5'd10, `OP_LOAD},
            `INST_INVALID
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b111, 5'd10, `OP_LOAD},
            `INST_INVALID
        );


        // OP_STORE-type Instructions
        test_inst_id(
            {7'b0000000, 5'd5, 5'd10, 3'b000, 5'd1, `OP_STORE},
            `INST_SB
        );

        test_inst_id(
            {7'b0000000, 5'd5, 5'd10, 3'b001, 5'd1, `OP_STORE},
            `INST_SH
        );

        test_inst_id(
            {7'b0000000, 5'd5, 5'd10, 3'b010, 5'd1, `OP_STORE},
            `INST_SW
        );

        test_inst_id(
            {7'b0000000, 5'd5, 5'd10, 3'b011, 5'd1, `OP_STORE},
            `INST_INVALID
        );

        test_inst_id(
            {7'b0000000, 5'd5, 5'd10, 3'b100, 5'd1, `OP_STORE},
            `INST_INVALID
        );

        test_inst_id(
            {7'b0000000, 5'd5, 5'd10, 3'b101, 5'd1, `OP_STORE},
            `INST_INVALID
        );

        test_inst_id(
            {7'b0000000, 5'd5, 5'd10, 3'b110, 5'd1, `OP_STORE},
            `INST_INVALID
        );

        test_inst_id(
            {7'b0000000, 5'd5, 5'd10, 3'b111, 5'd1, `OP_STORE},
            `INST_INVALID
        );

        // OP_BRANCH-type Instructions

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b000, 5'd1, `OP_BRANCH},
            `INST_BEQ
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b001, 5'd1, `OP_BRANCH},
            `INST_BNE
        );


        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b100, 5'd1, `OP_BRANCH},
            `INST_BLT
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b101, 5'd1, `OP_BRANCH},
            `INST_BGE
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b110, 5'd1, `OP_BRANCH},
            `INST_BLTU
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b111, 5'd1, `OP_BRANCH},
            `INST_BGEU
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b010, 5'd1, `OP_BRANCH},
            `INST_INVALID
        );

        test_inst_id(
            {7'b0000000, 5'd10, 5'd5, 3'b011, 5'd1, `OP_BRANCH},
            `INST_INVALID
        );

        // U-type Instructions

        test_inst_id(
            {20'b00000000000000000001, 5'd5, `OP_LUI},
            `INST_LUI
        );

        test_inst_id(
            {20'b00000000000000000001, 5'd5, `OP_AUIPC},
            `INST_AUIPC
        );

        // J-type Instructions

        test_inst_id(
            {20'b00000000000000000001, 5'd5, `OP_JAL},
            `INST_JAL
        );

        test_inst_id(
            {12'b000000000101, 5'd5, 3'b000, 5'd10, `OP_JALR},
            `INST_JALR
        );

        // OP_FENCE-type Instructions

        test_inst_id(
            {4'b0000, 4'b0011, 4'b1100, 5'd5, 5'd10, 3'b000, 5'd1, `OP_FENCE},
            `INST_FENCE
        );

        test_inst_id(
            {4'b0000, 4'b0011, 4'b1100, 5'd0, 3'b000, 5'd0, `OP_FENCE},
            `INST_FENCE
        );

        // OP_SYSTEM-type Instructions

        test_inst_id(
            {12'b000000000000, 5'd0, 3'b000, 5'd0, `OP_SYSTEM},
            `INST_ECALL
        );

        test_inst_id(
            {12'b000000000001, 5'd0, 3'b000, 5'd0, `OP_SYSTEM},
            `INST_EBREAK
        );

        test_inst_id(
            {12'b000000000010, 5'd0, 3'b000, 5'd0, `OP_SYSTEM},
            `INST_INVALID
        );

        test_inst_id(
            {12'b000000000000, 5'd1, 3'b000, 5'd0, `OP_SYSTEM},
            `INST_INVALID
        );

        test_inst_id(
            {12'b000000000000, 5'd0, 3'b000, 5'd1, `OP_SYSTEM},
            `INST_INVALID
        );

   
        test_inst_id(
            {12'b000000000000, 5'd0, 3'b000, 5'd0, `OP_SYSTEM},
            `INST_ECALL
        );

        test_inst_id(
            {12'b000000000001, 5'd0, 3'b000, 5'd0, `OP_SYSTEM},
            `INST_EBREAK
        );

        test_inst_id(
            {12'b000000000000, 5'd1, 3'b000, 5'd0, `OP_SYSTEM},
            `INST_INVALID
        );

        test_inst_id(
            {12'b000000000001, 5'd0, 3'b001, 5'd0, `OP_SYSTEM},
            `INST_INVALID
        );
        $finish;
    end
endmodule