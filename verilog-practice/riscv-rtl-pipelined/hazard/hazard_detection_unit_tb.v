
`timescale 1ns/1ps

module hazard_detection_unit_tb;

    // ID-stage inputs
    reg [4:0] id_rs1, id_rs2;
    reg id_rs1_used, id_rs2_used;
    reg id_early_branch;

    // EX-stage inputs
    reg [4:0] ex_rd;
    reg ex_reg_write;
    reg ex_mem_read;

    // MEM-stage inputs
    reg [4:0] mem_rd;
    reg mem_reg_write;
    reg mem_mem_read;

    // Outputs
    wire stall_if;
    wire stall_id;
    wire flush_ex;

    hazard_detection_unit uut (
        .id_rs1(id_rs1),
        .id_rs2(id_rs2),
        .id_rs1_used(id_rs1_used),
        .id_rs2_used(id_rs2_used),
        .id_early_branch(id_early_branch),

        .ex_rd(ex_rd),
        .ex_reg_write(ex_reg_write),
        .ex_mem_read(ex_mem_read),

        .mem_rd(mem_rd),
        .mem_reg_write(mem_reg_write),
        .mem_mem_read(mem_mem_read),

        .stall_if(stall_if),
        .stall_id(stall_id),
        .flush_ex(flush_ex)
    );

    // Reset inputs to an independent test configuration
    task clear_inputs;
        begin
            id_rs1 = 0;
            id_rs2 = 0;
            id_rs1_used = 0;
            id_rs2_used = 0;
            id_early_branch = 0;

            ex_rd = 0;
            ex_reg_write = 0;
            ex_mem_read = 0;

            mem_rd = 0;
            mem_reg_write = 0;
            mem_mem_read = 0;
        end
    endtask

    task check_result;
        input expected_stall_if;
        input expected_stall_id;
        input expected_flush_ex;
        input [8*80-1:0] test_name;

        begin
            #1;

            if (
                stall_if !== expected_stall_if ||
                stall_id !== expected_stall_id ||
                flush_ex !== expected_flush_ex
            ) begin
                $display("FAIL: %0s", test_name);

                $display("Expected: stall_if=%b stall_id=%b flush_ex=%b",
                    expected_stall_if,
                    expected_stall_id,
                    expected_flush_ex);

                $display("Actual:   stall_if=%b stall_id=%b flush_ex=%b",
                    stall_if, stall_id, flush_ex);

                $fatal(1);
            end
            else begin
                $display("PASS: %0s", test_name);
            end
        end
    endtask

    initial begin

        clear_inputs();

        // Test 1: No dependencies
        check_result(0, 0, 0, "No dependencies");

        // Test 2: EX ALU producer, ordinary ID consumer
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 1;

        ex_rd = 5;
        ex_reg_write = 1;

        check_result(0, 0, 0,
            "EX ALU dependency with ordinary instruction");

        // Test 3: EX load producer, ordinary ID consumer
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 1;

        ex_rd = 5;
        ex_reg_write = 1;
        ex_mem_read = 1;

        check_result(1, 1, 1,
            "EX load dependency with ordinary instruction");

        // Test 4: EX ALU producer, early consumer
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 1;
        id_early_branch = 1;

        ex_rd = 5;
        ex_reg_write = 1;

        check_result(1, 1, 1,
            "EX ALU dependency with branch");

        // Test 5: EX load producer, early consumer
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 1;
        id_early_branch = 1;

        ex_rd = 5;
        ex_reg_write = 1;
        ex_mem_read = 1;

        check_result(1, 1, 1,
            "EX load dependency with branch");

        // Test 6: Same load has advanced to MEM
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 1;
        id_early_branch = 1;

        mem_rd = 5;
        mem_reg_write = 1;
        mem_mem_read = 1;

        check_result(1, 1, 1,
            "MEM load dependency with branch");

        // Test 7: MEM load dependency, ordinary consumer
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 1;

        mem_rd = 5;
        mem_reg_write = 1;
        mem_mem_read = 1;

        check_result(0, 0, 0,
            "MEM load dependency with ordinary instruction");

        // Test 8: Destination register does not match
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 1;
        id_early_branch = 1;

        ex_rd = 6;
        ex_reg_write = 1;

        check_result(0, 0, 0,
            "Non-matching EX destination");

        // Test 9: Dependency on x0
        clear_inputs();

        id_rs1 = 0;
        id_rs1_used = 1;
        id_early_branch = 1;

        ex_rd = 0;
        ex_reg_write = 1;
        ex_mem_read = 1;

        check_result(0, 0, 0,
            "No hazard involving x0");

        // Test 10: Unused source must not cause a hazard
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 0;
        id_early_branch = 1;

        ex_rd = 5;
        ex_reg_write = 1;

        check_result(0, 0, 0,
            "Unused source register");

        // Test 11: rs2 dependency
        clear_inputs();

        id_rs2 = 9;
        id_rs2_used = 1;
        id_early_branch = 1;

        ex_rd = 9;
        ex_reg_write = 1;

        check_result(1, 1, 1,
            "EX dependency through rs2");

        // Test 12: Either source can cause a hazard
        clear_inputs();

        id_rs1 = 5;
        id_rs2 = 9;
        id_rs1_used = 1;
        id_rs2_used = 1;

        ex_rd = 9;
        ex_reg_write = 1;
        ex_mem_read = 1;

        check_result(1, 1, 1,
            "EX dependency through rs2 with both sources used");

        // Test 13: MEM producer must actually write a register
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 1;
        id_early_branch = 1;

        mem_rd = 5;
        mem_reg_write = 0;
        mem_mem_read = 1;

        check_result(0, 0, 0,
            "MEM load without register write");

        // Test 14: EX producer must actually write a register
        clear_inputs();

        id_rs1 = 5;
        id_rs1_used = 1;
        id_early_branch = 1;

        ex_rd = 5;
        ex_reg_write = 0;
        ex_mem_read = 0;

        check_result(0, 0, 0,
            "EX instruction without register write");

        $finish;
    end

endmodule
