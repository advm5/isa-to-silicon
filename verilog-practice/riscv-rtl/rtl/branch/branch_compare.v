`include "branch_defs.vh"

module branch_compare(
    input [31:0] reg_data1,
    input [31:0] reg_data2,
    input [2:0] comp_type,
    output reg branch_taken
);

    always@(*) begin
        case(comp_type)
            `BEQ: 
                branch_taken = (reg_data1==reg_data2);
            `BNE:
                branch_taken = (reg_data1!=reg_data2);
            `BLT:
                branch_taken = ($signed(reg_data1)<$signed(reg_data2));
            `BGE:
                branch_taken = !($signed(reg_data1)<$signed(reg_data2));
            `BLTU:
                branch_taken = (reg_data1 < reg_data2);
            `BGEU:
                branch_taken = !(reg_data1 < reg_data2);
            default:
                branch_taken = 1'b0;
        endcase
    end
endmodule