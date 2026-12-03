
module forwarding_unit (
    // EX-stage source registers
    input [4:0] ex_rs1,
    input [4:0] ex_rs2,

    // ID-stage source registers
    input [4:0] id_rs1,
    input [4:0] id_rs2,

    // EX/MEM destination
    input [4:0] ex_mem_rd,
    input ex_mem_reg_write,
    input ex_mem_mem_read,

    // MEM/WB destination
    input [4:0] mem_wb_rd,
    input mem_wb_reg_write,

    // ID-stage source usage
    input id_rs1_used,
    input id_rs2_used,

    // EX-stage source usage
    input ex_rs1_used,
    input ex_rs2_used,

    // Forwarding selections
    output reg [1:0] forward_ex_a,
    output reg [1:0] forward_ex_b,

    output reg [1:0] forward_id_a,
    output reg [1:0] forward_id_b
);

    always @(*) begin

        // Default: register-file values
        forward_ex_a = 2'b00;
        forward_ex_b = 2'b00;

        forward_id_a = 2'b00;
        forward_id_b = 2'b00;

        if (ex_rs1_used && ex_rs1 != 5'b0) begin

            // Check youngest producer first
            if (ex_mem_reg_write &&
                ex_mem_rd != 5'b0 &&
                ex_mem_rd == ex_rs1) begin

                // EX/MEM value is available
                if (!ex_mem_mem_read)
                    forward_ex_a = 2'b01;

                // If this is a load, block fallback.
                // Hazard unit must stall if necessary.

            end

            // Only check MEM/WB if EX/MEM doesn't match
            else if (mem_wb_reg_write &&
                     mem_wb_rd != 5'b0 &&
                     mem_wb_rd == ex_rs1) begin

                forward_ex_a = 2'b10;

            end
        end


        if (ex_rs2_used && ex_rs2 != 5'b0) begin

            if (ex_mem_reg_write &&
                ex_mem_rd != 5'b0 &&
                ex_mem_rd == ex_rs2) begin

                if (!ex_mem_mem_read)
                    forward_ex_b = 2'b01;

            end

            else if (mem_wb_reg_write &&
                     mem_wb_rd != 5'b0 &&
                     mem_wb_rd == ex_rs2) begin

                forward_ex_b = 2'b10;

            end
        end


        if (id_rs1_used && id_rs1 != 5'b0) begin

            if (ex_mem_reg_write &&
                ex_mem_rd != 5'b0 &&
                ex_mem_rd == id_rs1) begin

                // EX/MEM forwarding selection for ID
                if (!ex_mem_mem_read)
                    forward_id_a = 2'b10;

            end

            else if (mem_wb_reg_write &&
                     mem_wb_rd != 5'b0 &&
                     mem_wb_rd == id_rs1) begin

                // MEM/WB forwarding selection for ID
                forward_id_a = 2'b01;

            end
        end
        

        if (id_rs2_used && id_rs2 != 5'b0) begin

            if (ex_mem_reg_write &&
                ex_mem_rd != 5'b0 &&
                ex_mem_rd == id_rs2) begin

                if (!ex_mem_mem_read)
                    forward_id_b = 2'b10;

            end

            else if (mem_wb_reg_write &&
                     mem_wb_rd != 5'b0 &&
                     mem_wb_rd == id_rs2) begin

                forward_id_b = 2'b01;

            end
        end

    end

endmodule
