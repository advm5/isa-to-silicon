module if_stage(
    input clk,
    input reset,
    input enable,
    input [31:0] redirect_addr,
    input redirect_enable,
    output [31:0] instruction,
    output reg [31:0] pc, 
    output [31:0] pc_plus_4
);

    reg [31:0] next_pc;
    parameter REST_PC = 32'h00000000;
    assign pc_plus_4 = pc + 32'd4;

    instruction_memory instruction_memory_unit(
        .address(pc),
        .instruction(instruction)
    );

    always @(*) begin
        if (redirect_enable)
            next_pc = redirect_addr;
        else
            next_pc = pc_plus_4;
    end

    always @(posedge clk) begin
        if (reset)
            pc <= REST_PC;
        else if (enable)
            pc <= next_pc;
    end

endmodule