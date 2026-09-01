`include "instr_defs.vh"

module instr_decoder(
    input [31:0] instruction,

    output [4:0] rd,
    output [4:0] rs1,
    output [4:0] rs2,
    output [6:0] opcode,
    output [2:0] funct3,
    output [6:0] funct7,
    output reg [2:0] inst_type,
    output reg [5:0] inst_id
);


    always @(*) begin
        case(opcode)
            `OP_R:      inst_type = `R;
            `OP_I:      inst_type = `I;
            `OP_LOAD:   inst_type = `I;
            `OP_STORE:  inst_type = `S;
            `OP_BRANCH: inst_type = `B;
            `OP_LUI:    inst_type = `U;
            `OP_AUIPC:  inst_type = `U;
            `OP_JAL:    inst_type = `J;
            `OP_JALR:   inst_type = `I;
            default:    inst_type = 3'bxxx;
        endcase
    end

    always @(*) begin
        inst_id = 6'b111111;
        if (opcode == `OP_R) begin
            case (funct3)
                3'b000: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_ADD;
                    else if (funct7 == 7'b0100000)
                        inst_id = `INST_SUB;
                end

                3'b001: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_SLL;
                end

                3'b010: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_SLT;
                end

                3'b011: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_SLTU;
                end

                3'b100: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_XOR;
                end

                3'b101: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_SRL;
                    else if (funct7 == 7'b0100000)
                        inst_id = `INST_SRA;
                end

                3'b110: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_OR;
                end

                3'b111: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_AND;
                end

                default: inst_id = 6'b111111;
            endcase
        end


        if (opcode == `OP_I) begin
            case (funct3)
                3'b000: inst_id = `INST_ADDI;

                3'b001: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_SLLI;
                end

                3'b010: inst_id = `INST_SLTI;

                3'b011: inst_id = `INST_SLTIU;

                3'b100: inst_id = `INST_XORI;

                3'b101: begin
                    if (funct7 == 7'b0000000)
                        inst_id = `INST_SRLI;
                    else if (funct7 == 7'b0100000)
                        inst_id = `INST_SRAI;
                end

                3'b110: inst_id = `INST_ORI;

                3'b111: inst_id = `INST_ANDI;

                default: inst_id = 6'b111111;
            endcase
        end



    end

    assign rd = instruction[11:7];
    assign rs1 = instruction[19:15];
    assign rs2 = instruction[24:20];
    
    assign opcode = instruction[6:0];
    assign funct3 = instruction[14:12];
    assign funct7 = instruction[31:25];

endmodule