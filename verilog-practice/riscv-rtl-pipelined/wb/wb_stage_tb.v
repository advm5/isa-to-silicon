
module wb_stage_tb;

    reg [31:0] mem_read_data;
    reg [31:0] alu_result;
    reg [31:0] pc_plus_4;
    reg [31:0] immediate;
    reg [1:0] write_back_sel;

    wire [31:0] write_back;

    integer errors = 0;

    wb_stage uut (
        .mem_read_data(mem_read_data),
        .alu_result(alu_result),
        .pc_plus_4(pc_plus_4),
        .immediate(immediate),
        .write_back_sel(write_back_sel),
        .write_back(write_back)
    );

    initial begin

        mem_read_data = 32'h87654321;
        alu_result = 32'h12345678;
        pc_plus_4 = 32'h00000104;
        immediate = 32'h00001234;


        // ALU

        write_back_sel = 2'b00;
        #1;

        if (write_back !== alu_result) begin
            $display("FAIL: Expected ALU result %h, got %h",
                     alu_result, write_back);
            errors = errors + 1;
        end


        // Memory 

        write_back_sel = 2'b01;
        #1;

        if (write_back !== mem_read_data) begin
            $display("FAIL: Expected memory data %h, got %h",
                     mem_read_data, write_back);
            errors = errors + 1;
        end


        // PC_PLUS_4

        write_back_sel = 2'b10;
        #1;

        if (write_back !== pc_plus_4) begin
            $display("FAIL: Expected PC + 4 %h, got %h",
                     pc_plus_4, write_back);
            errors = errors + 1;
        end

        // Immediate

        write_back_sel = 2'b11;
        #1;

        if (write_back !== immediate) begin
            $display("FAIL: Expected immediate %h, got %h",
                     immediate, write_back);
            errors = errors + 1;
        end


        if (errors == 0)
            $display("WB stage integration test PASSED.");
        else
            $display("WB stage integration test FAILED: %0d errors", errors);

        $finish;
    end

endmodule
