
`timescale 1ns/1ps

module forwarding_unit_tb;

    reg [4:0] ex_rs1, ex_rs2;
    reg [4:0] id_rs1, id_rs2;

    reg [4:0] ex_mem_rd;
    reg ex_mem_reg_write;
    reg ex_mem_mem_read;

    reg [4:0] mem_wb_rd;
    reg mem_wb_reg_write;

    reg id_rs1_used, id_rs2_used;
    reg ex_rs1_used, ex_rs2_used;

    wire [1:0] forward_ex_a, forward_ex_b;
    wire [1:0] forward_id_a, forward_id_b;

    forwarding_unit uut (
        .ex_rs1(ex_rs1),
        .ex_rs2(ex_rs2),
        .id_rs1(id_rs1),
        .id_rs2(id_rs2),

        .ex_mem_rd(ex_mem_rd),
        .ex_mem_reg_write(ex_mem_reg_write),
        .ex_mem_mem_read(ex_mem_mem_read),

        .mem_wb_rd(mem_wb_rd),
        .mem_wb_reg_write(mem_wb_reg_write),

        .id_rs1_used(id_rs1_used),
        .id_rs2_used(id_rs2_used),
        .ex_rs1_used(ex_rs1_used),
        .ex_rs2_used(ex_rs2_used),

        .forward_ex_a(forward_ex_a),
        .forward_ex_b(forward_ex_b),
        .forward_id_a(forward_id_a),
        .forward_id_b(forward_id_b)
    );

    task check_result;
        input [1:0] expected_ex_a;
        input [1:0] expected_ex_b;
        input [1:0] expected_id_a;
        input [1:0] expected_id_b;
        input [200*8-1:0] test_name;

        begin
            #1;

            if (
                forward_ex_a !== expected_ex_a ||
                forward_ex_b !== expected_ex_b ||
                forward_id_a !== expected_id_a ||
                forward_id_b !== expected_id_b
            ) begin
                $display("FAIL: %0s", test_name);
                $display("Expected: EX_A=%b EX_B=%b ID_A=%b ID_B=%b",
                    expected_ex_a, expected_ex_b,
                    expected_id_a, expected_id_b);

                $display("Actual:   EX_A=%b EX_B=%b ID_A=%b ID_B=%b",
                    forward_ex_a, forward_ex_b,
                    forward_id_a, forward_id_b);

                $fatal(1);
            end

            else begin
                $display("PASS: %0s", test_name);
            end
        end
    endtask

    initial begin

        // Initialize all inputs
        ex_rs1 = 0;
        ex_rs2 = 0;
        id_rs1 = 0;
        id_rs2 = 0;

        ex_mem_rd = 0;
        ex_mem_reg_write = 0;
        ex_mem_mem_read = 0;

        mem_wb_rd = 0;
        mem_wb_reg_write = 0;

        id_rs1_used = 0;
        id_rs2_used = 0;
        ex_rs1_used = 0;
        ex_rs2_used = 0;

        check_result(0, 0, 0, 0, "No dependencies");

        // Test 1: EX/MEM -> EX rs1
        ex_rs1 = 5;
        ex_rs1_used = 1;
        ex_mem_rd = 5;
        ex_mem_reg_write = 1;

        check_result(2'b01, 0, 0, 0, "EX/MEM to EX rs1");

        // Test 2: MEM/WB -> EX rs1
        ex_mem_reg_write = 0;
        mem_wb_rd = 5;
        mem_wb_reg_write = 1;

        check_result(2'b10, 0, 0, 0, "MEM/WB to EX rs1");

        // Test 3: EX/MEM takes priority over MEM/WB
        ex_mem_reg_write = 1;

        check_result(2'b01, 0, 0, 0, "EX/MEM priority over MEM/WB in EX");

        // Test 4: EX/MEM load blocks MEM/WB fallback
        ex_mem_mem_read = 1;

        check_result(0, 0, 0, 0, "EX/MEM load blocks EX fallback");

        // Reset EX forwarding setup
        ex_rs1_used = 0;
        ex_mem_mem_read = 0;
        ex_mem_reg_write = 0;
        mem_wb_reg_write = 0;

        // Test 5: EX/MEM -> ID rs1
        id_rs1 = 7;
        id_rs1_used = 1;
        ex_mem_rd = 7;
        ex_mem_reg_write = 1;

        check_result(0, 0, 2'b10, 0, "EX/MEM to ID rs1");

        // Test 6: MEM/WB -> ID rs1
        ex_mem_reg_write = 0;
        mem_wb_rd = 7;
        mem_wb_reg_write = 1;

        check_result(0, 0, 2'b01, 0, "MEM/WB to ID rs1");

        // Test 7: EX/MEM priority in ID
        ex_mem_reg_write = 1;

        check_result(0, 0, 2'b10, 0, "EX/MEM priority over MEM/WB in ID");

        // Test 8: EX/MEM load blocks MEM/WB fallback in ID
        ex_mem_mem_read = 1;

        check_result(0, 0, 0, 0, "EX/MEM load blocks ID fallback");

        // Test 9: x0 must never be forwarded
        ex_rs1 = 0;
        id_rs1 = 0;
        ex_rs1_used = 1;
        ex_mem_rd = 0;
        mem_wb_rd = 0;
        ex_mem_mem_read = 0;

        check_result(0, 0, 0, 0, "No forwarding from x0");

        // Test 10: Unused sources must not be forwarded
        ex_rs1 = 5;
        id_rs1 = 7;
        ex_rs1_used = 0;
        id_rs1_used = 0;
        ex_mem_rd = 5;
        mem_wb_rd = 7;
        ex_mem_reg_write = 1;
        mem_wb_reg_write = 1;

        check_result(0, 0, 0, 0, "Unused sources");

        // Test 11: EX rs2 forwarding
        ex_rs2 = 9;
        ex_rs2_used = 1;
        ex_mem_rd = 9;

        check_result(0, 2'b01, 0, 0, "EX/MEM to EX rs2");

        // Test 12: ID rs2 forwarding
        id_rs2 = 11;
        id_rs2_used = 1;
        ex_mem_rd = 11;

        check_result(0, 0, 0, 2'b10, "EX/MEM to ID rs2");

        $finish;
    end

endmodule
