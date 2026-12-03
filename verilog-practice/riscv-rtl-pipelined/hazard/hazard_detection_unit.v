
module hazard_detection_unit (

    // ID-stage source registers
    input [4:0] id_rs1,
    input [4:0] id_rs2,
    input id_rs1_used,
    input id_rs2_used,

    // Early consumer: conditional branch or JALR
    input id_early_branch,

    // ID/EX: instruction currently in EX
    input [4:0] ex_rd,
    input ex_reg_write,
    input ex_mem_read,

    // EX/MEM: instruction currently in MEM
    input [4:0] mem_rd,
    input mem_reg_write,
    input mem_mem_read,

    // Hazard controls
    output reg stall_if,
    output reg stall_id,
    output reg flush_ex

);

    wire id_depends_on_ex;
    wire id_depends_on_mem;

    assign id_depends_on_ex =
        (id_rs1_used && id_rs1 != 5'b0 &&
         id_rs1 == ex_rd) ||
        (id_rs2_used && id_rs2 != 5'b0 &&
         id_rs2 == ex_rd);

    assign id_depends_on_mem =
        (id_rs1_used && id_rs1 != 5'b0 &&
         id_rs1 == mem_rd) ||
        (id_rs2_used && id_rs2 != 5'b0 &&
         id_rs2 == mem_rd);

    always @(*) begin

        // Default: normal pipeline advancement
        stall_if = 1'b0;
        stall_id = 1'b0;
        flush_ex = 1'b0;

        if (ex_rd != 5'b0 &&
            id_depends_on_ex &&
            (
                ex_mem_read ||
                (id_early_branch && ex_reg_write)
            )) begin

            stall_if = 1'b1;
            stall_id = 1'b1;
            flush_ex = 1'b1;

        end

        else if (id_early_branch &&
                 mem_mem_read &&
                 mem_reg_write &&
                 mem_rd != 5'b0 &&
                 id_depends_on_mem) begin

            stall_if = 1'b1;
            stall_id = 1'b1;
            flush_ex = 1'b1;

        end

    end

endmodule
