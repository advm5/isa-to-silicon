`include "instr_defs.vh"

// Generates sign-extended immediates for supported instruction formats

module imm_gen(
    input [31:0] instruction,
    input [2:0] inst_type,
    output reg [31:0] immediate
);

    always@(*) begin
        case(inst_type)
            `B: begin
                immediate = {
                    {20{instruction[31]}},
                    instruction[7],
                    instruction[30:25],
                    instruction[11:8],
                    1'b0
                };
            end

            `S: begin
                immediate ={ 
                    {20{instruction[31]}},
                    instruction[31:25],
                    instruction[11:7]
                };
            end

            `I: begin
                immediate = {
                    {20{instruction[31]}},
                    instruction[31:20]
                };
            end

            `U: begin
                immediate = {
                    instruction[31:12],
                    12'b0
                };
            end

            `J: begin
                immediate = {
                    {11{instruction[31]}},
                    instruction[31],
                    instruction[19:12],
                    instruction[20],
                    instruction[30:21],
                    1'b0
                };
            end

            default: immediate = 32'b0;

        endcase
    end
endmodule