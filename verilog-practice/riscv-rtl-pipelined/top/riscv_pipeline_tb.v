// =============================================================================
// riscv_pipeline_tb.v  --  comprehensive self-checking testbench for the
//                          5-stage RV32I pipeline (riscv_pipeline.v)
//
// Run:    iverilog -g2012 -o pipe_tb.vvp <your RTL files> riscv_pipeline_tb.v && vvp pipe_tb.vvp
// Waves:  add -DDUMP to the iverilog command, then open riscv_pipeline_tb.vcd in GTKWave
//         (the signal `current_case` shows which test is running).
// Optional direct counters (names are design specific, so they are opt-in):
//         -DSTALL_SIG=dut.<your_hazard_unit>.<stall_net>   -DFLUSH_SIG=dut.redirect_enable
//         When defined, the number of cycles each signal is high is compared with the
//         stall / flush counts predicted for the test.
//
// How it works
//   * Every test is a small program loaded into instruction memory, run from a fresh
//     reset, and stopped when its last instruction (addi x31,x0,0x5A5) reaches write-back.
//   * At that point ALL 32 registers are compared with a reference RV32I model, so a
//     wrong-path write or a stale forwarded value anywhere is caught, not only in the
//     register a test "meant" to check.  Operands that matter are preset to a deliberately
//     wrong "stale" value so a missed forward/stall changes the outcome.
//   * Timing: the number of cycles to reach the marker is measured.  The first test
//     (cal_baseline, hazard-free) calibrates the fixed pipeline-fill latency L0; for every
//     other test   cycles = instructions + stall_cycles + flush_cycles + L0   is checked.
//     This is the "stall counter": it needs no knowledge of your internal signal names.
//     Timing mismatches are reported separately from functional failures.
//
// Hazard rules assumed for the timing prediction (edit the cases, not the DUT, if your
// design intentionally differs):
//     ALU -> ALU (any distance) ........................ 0 stalls (forwarding)
//     load -> ALU/address (distance 1) ................. 1 stall ; distance >= 2 ... 0
//     ALU -> branch/JALR (distance 1) .................. 1 stall ; distance >= 2 ... 0
//     load -> branch/JALR (distance 1 / 2 / >=3) ....... 2 / 1 / 0 stalls
//     taken branch, JAL, JALR (resolved in ID) ......... 1 flush bubble
//
// Data memory is used at byte addresses DBASE .. DBASE+0x7F (base kept in x10).
// Change DBASE below if your data memory is smaller than that or lives elsewhere.
// Requires the same hierarchy your other testbenches already use:
//     dut.if_stage_unit.instruction_memory_unit.memory[]   dut.regfile_unit.registers[]
// Tests never read data memory that they have not written first.
//
// GENERATED FILE: expected register values and stall counts come from a reference RV32I
// model (cross-checked against the Unicorn RISC-V emulator).  One output line per test,
// grouped: 0 calibration, 1 forwarding, 2 ALU, 3 memory, 4 load-use, 5 branch hazards,
// 6 branch conditions, 7 JAL/JALR, 8 flush & stall interaction, 9 programs (loops, fib, sort).
// =============================================================================
`timescale 1ns/1ps

module riscv_pipeline_tb;

    // ------------------------------------------------------------------ configuration
    localparam [31:0] DBASE      = 32'h00000020;
    localparam        MAXCYC     = 4000;          // timeout per test
    localparam        MARKER_REG = 31;
    localparam [31:0] MARKER_VAL = 32'h000005A5;

    reg clk;
    reg reset;

    riscv_pipeline dut (
        .clk  (clk),
        .reset(reset)
    );

    always #5 clk = ~clk;

    // ------------------------------------------------------------------ bookkeeping
    integer cycle;                 // clock edges since reset release
    integer L0;                    // pipeline fill latency (measured by cal_baseline)
    integer n_tests, n_func_fail, n_timing_mis, n_sig_mis;
    reg [8*40-1:0] current_case;
    reg            counting;
    integer        stall_cnt, flush_cnt;
    reg [31:0]     preset_val [0:31];
    reg [31:0]     exp_val    [0:31];

`ifdef STALL_SIG
    always @(posedge clk) if (counting && (`STALL_SIG)) stall_cnt = stall_cnt + 1;
`endif
`ifdef FLUSH_SIG
    always @(posedge clk) if (counting && (`FLUSH_SIG)) flush_cnt = flush_cnt + 1;
`endif

    // ------------------------------------------------------------------ helpers
    task imem_w(input integer idx, input [31:0] w);
        begin
            dut.if_stage_unit.instruction_memory_unit.memory[idx] = w;
        end
    endtask

    task set_reg(input integer r, input [31:0] v);
        begin
            dut.regfile_unit.registers[r] = v;
            preset_val[r] = v;
        end
    endtask

    task exp_init;
        integer i;
        begin
            for (i = 0; i < 32; i = i + 1) exp_val[i] = preset_val[i];
        end
    endtask

    task exp_set(input integer r, input [31:0] v);
        begin
            exp_val[r] = v;
        end
    endtask

    // Put the DUT into reset with NOP-filled instruction memory and a zeroed register file.
    task begin_case(input [8*40-1:0] name);
        integer i;
        begin
            current_case = name;
            reset = 1'b1;
            for (i = 0; i < 1024; i = i + 1)
                dut.if_stage_unit.instruction_memory_unit.memory[i] = 32'h00000013;
            for (i = 0; i < 32; i = i + 1) begin
                dut.regfile_unit.registers[i] = 32'b0;
                preset_val[i] = 32'b0;
            end
        end
    endtask

    // Release reset, run until the marker retires, compare every register, check timing.
    task run_case(input integer n_instr, input integer n_stalls, input integer n_flush, input integer chk);
        integer i, nbad, meas_pen, exp_pen, cpi100;
        reg done, tmis, smis;
        begin
            n_tests = n_tests + 1;
            @(posedge clk);
            @(posedge clk);
            @(negedge clk);
            reset     = 1'b0;
            cycle     = 0;
            stall_cnt = 0;
            flush_cnt = 0;
            counting  = 1'b1;
            done      = 1'b0;
            while (!done && cycle < MAXCYC) begin
                @(posedge clk);
                #1;
                cycle = cycle + 1;
                if (dut.regfile_unit.registers[MARKER_REG] === MARKER_VAL) done = 1'b1;
            end
            counting = 1'b0;

            // ---- functional check: whole register file
            nbad = 0;
            for (i = 0; i < 32; i = i + 1) begin
                if (dut.regfile_unit.registers[i] !== exp_val[i]) begin
                    if (nbad == 0) $display("[FAIL ] %0s", current_case);
                    $display("         x%0d expected 0x%08h, got 0x%08h", i, exp_val[i], dut.regfile_unit.registers[i]);
                    nbad = nbad + 1;
                end
            end
            if (!done) begin
                if (nbad == 0) $display("[FAIL ] %0s", current_case);
                $display("         TIMEOUT: end-of-program marker never retired within %0d cycles", MAXCYC);
                nbad = nbad + 1;
            end
            if (nbad != 0) n_func_fail = n_func_fail + 1;

            // ---- timing
            if (chk == 2) L0 = cycle - n_instr;                 // calibration run
            meas_pen = cycle - n_instr - L0;
            exp_pen  = n_stalls + n_flush;
            tmis = 1'b0;
            smis = 1'b0;
            if (done && chk == 1 && meas_pen != exp_pen) tmis = 1'b1;
`ifdef STALL_SIG
            if (done && chk == 1 && stall_cnt != n_stalls) smis = 1'b1;
`endif
`ifdef FLUSH_SIG
            if (done && chk == 1 && flush_cnt != n_flush) smis = 1'b1;
`endif
            if (tmis) n_timing_mis = n_timing_mis + 1;
            if (smis) n_sig_mis    = n_sig_mis + 1;

            if (nbad == 0) begin
                if (chk == 1)
                    $display("[%0s] %0s   instr %0d, stall+flush cycles: expected %0d (%0d+%0d), measured %0d%0s",
                             tmis ? "TIMING" : (smis ? "SIGNAL" : " PASS "), current_case, n_instr, exp_pen, n_stalls, n_flush,
                             meas_pen, tmis ? "  <-- differs from hazard table" : (smis ? "  <-- cycle count ok, signal counts differ" : ""));
                else if (chk == 2)
                    $display("[ PASS ] %0s   (calibration: pipeline fill latency L0 = %0d cycles)", current_case, L0);
                else
                    $display("[ PASS ] %0s   instr %0d, stall+flush cycles measured %0d (not asserted)",
                             current_case, n_instr, meas_pen);
            end else if (done && chk == 1) begin
                $display("         (timing: expected %0d stall+flush cycles, measured %0d)", exp_pen, meas_pen);
            end
            if (done && n_instr >= 20 && nbad == 0) begin
                cpi100 = ((n_instr + meas_pen) * 100) / n_instr;
                $display("         CPI (excluding pipeline fill) = %0d.%02d", cpi100 / 100, cpi100 % 100);
            end
`ifdef STALL_SIG
            if (smis) $display("         STALL_SIG high for %0d cycles (expected %0d)", stall_cnt, n_stalls);
`endif
`ifdef FLUSH_SIG
            if (smis) $display("         FLUSH_SIG high for %0d cycles (expected %0d)", flush_cnt, n_flush);
`endif
        end
    endtask

    // =============================================================================
    //                                    TESTS
    // =============================================================================


    // ---- cal_baseline: 8 independent ADDIs; measures the fixed pipeline fill latency used by every timing check
    task t_cal_baseline;
        begin
            begin_case("cal_baseline");
            imem_w(0, 32'h00300093); //    0: addi x1, x0, 3
            imem_w(1, 32'h00600113); //    1: addi x2, x0, 6
            imem_w(2, 32'h00900193); //    2: addi x3, x0, 9
            imem_w(3, 32'h00c00213); //    3: addi x4, x0, 12
            imem_w(4, 32'h00f00293); //    4: addi x5, x0, 15
            imem_w(5, 32'h01200313); //    5: addi x6, x0, 18
            imem_w(6, 32'h01500393); //    6: addi x7, x0, 21
            imem_w(7, 32'h01800413); //    7: addi x8, x0, 24
            imem_w(8, 32'h5a500f93); //    8: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000003);
            exp_set(2, 32'h00000006);
            exp_set(3, 32'h00000009);
            exp_set(4, 32'h0000000c);
            exp_set(5, 32'h0000000f);
            exp_set(6, 32'h00000012);
            exp_set(7, 32'h00000015);
            exp_set(8, 32'h00000018);
            exp_set(31, 32'h000005a5);
            run_case(9, 0, 0, 2);
        end
    endtask

    // ---- fwd_rs1_dist1: EX/MEM -> EX on rs1; stale value would give 78
    task t_fwd_rs1_dist1;
        begin
            begin_case("fwd_rs1_dist1");
            imem_w(0, 32'h00500093); //    0: addi x1, x0, 5
            imem_w(1, 32'h00108113); //    1: addi x2, x1, 1
            imem_w(2, 32'h5a500f93); //    2: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000005);
            exp_set(2, 32'h00000006);
            exp_set(31, 32'h000005a5);
            run_case(3, 0, 0, 1);
        end
    endtask

    // ---- fwd_rs2_dist1: EX/MEM -> EX on rs2
    task t_fwd_rs2_dist1;
        begin
            begin_case("fwd_rs2_dist1");
            imem_w(0, 32'h00500093); //    0: addi x1, x0, 5
            imem_w(1, 32'h00118133); //    1: add x2, x3, x1
            imem_w(2, 32'h5a500f93); //    2: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(3, 32'h00000064);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000005);
            exp_set(2, 32'h00000069);
            exp_set(31, 32'h000005a5);
            run_case(3, 0, 0, 1);
        end
    endtask

    // ---- fwd_rs1_dist2: MEM/WB -> EX on rs1
    task t_fwd_rs1_dist2;
        begin
            begin_case("fwd_rs1_dist2");
            imem_w(0, 32'h00900093); //    0: addi x1, x0, 9
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00108113); //    2: addi x2, x1, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000009);
            exp_set(2, 32'h0000000a);
            exp_set(31, 32'h000005a5);
            run_case(4, 0, 0, 1);
        end
    endtask

    // ---- fwd_dist3_regfile: producer is in WB while consumer is in ID: write-then-read through the register file
    task t_fwd_dist3_regfile;
        begin
            begin_case("fwd_dist3_regfile");
            imem_w(0, 32'h00900093); //    0: addi x1, x0, 9
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00108113); //    3: addi x2, x1, 1
            imem_w(4, 32'h5a500f93); //    4: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000009);
            exp_set(2, 32'h0000000a);
            exp_set(31, 32'h000005a5);
            run_case(5, 0, 0, 1);
        end
    endtask

    // ---- fwd_both_operands: rs1 and rs2 forwarded from different stages in the same instruction (both orderings)
    task t_fwd_both_operands;
        begin
            begin_case("fwd_both_operands");
            imem_w(0, 32'h00300093); //    0: addi x1, x0, 3
            imem_w(1, 32'h00400113); //    1: addi x2, x0, 4
            imem_w(2, 32'h002081b3); //    2: add x3, x1, x2
            imem_w(3, 32'h00900113); //    3: addi x2, x0, 9
            imem_w(4, 32'h00200093); //    4: addi x1, x0, 2
            imem_w(5, 32'h40208233); //    5: sub x4, x1, x2
            imem_w(6, 32'h5a500f93); //    6: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(2, 32'h00000058);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000002);
            exp_set(2, 32'h00000009);
            exp_set(3, 32'h00000007);
            exp_set(4, 32'hfffffff9);
            exp_set(31, 32'h000005a5);
            run_case(7, 0, 0, 1);
        end
    endtask

    // ---- fwd_same_producer_both: one producer feeds rs1 and rs2 of the consumer
    task t_fwd_same_producer_both;
        begin
            begin_case("fwd_same_producer_both");
            imem_w(0, 32'h00600093); //    0: addi x1, x0, 6
            imem_w(1, 32'h00108133); //    1: add x2, x1, x1
            imem_w(2, 32'h5a500f93); //    2: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000006);
            exp_set(2, 32'h0000000c);
            exp_set(31, 32'h000005a5);
            run_case(3, 0, 0, 1);
        end
    endtask

    // ---- fwd_newest_writer_wins: two in-flight writers of x1: EX/MEM must beat MEM/WB
    task t_fwd_newest_writer_wins;
        begin
            begin_case("fwd_newest_writer_wins");
            imem_w(0, 32'h00a00093); //    0: addi x1, x0, 10
            imem_w(1, 32'h00508093); //    1: addi x1, x1, 5
            imem_w(2, 32'h00008133); //    2: add x2, x1, x0
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000000f);
            exp_set(2, 32'h0000000f);
            exp_set(31, 32'h000005a5);
            run_case(4, 0, 0, 1);
        end
    endtask

    // ---- fwd_three_writers: three in-flight writers of x1 with different values: newest must win
    task t_fwd_three_writers;
        begin
            begin_case("fwd_three_writers");
            imem_w(0, 32'h00100093); //    0: addi x1, x0, 1
            imem_w(1, 32'h00200093); //    1: addi x1, x0, 2
            imem_w(2, 32'h00300093); //    2: addi x1, x0, 3
            imem_w(3, 32'h00008133); //    3: add x2, x1, x0
            imem_w(4, 32'h5a500f93); //    4: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000003);
            exp_set(2, 32'h00000003);
            exp_set(31, 32'h000005a5);
            run_case(5, 0, 0, 1);
        end
    endtask

    // ---- fwd_chain: six-deep dependent chain, every instruction needs the previous result
    task t_fwd_chain;
        begin
            begin_case("fwd_chain");
            imem_w(0, 32'h00100093); //    0: addi x1, x0, 1
            imem_w(1, 32'h00108133); //    1: add x2, x1, x1
            imem_w(2, 32'h002101b3); //    2: add x3, x2, x2
            imem_w(3, 32'h00318233); //    3: add x4, x3, x3
            imem_w(4, 32'h004202b3); //    4: add x5, x4, x4
            imem_w(5, 32'h00528333); //    5: add x6, x5, x5
            imem_w(6, 32'h5a500f93); //    6: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000001);
            exp_set(2, 32'h00000002);
            exp_set(3, 32'h00000004);
            exp_set(4, 32'h00000008);
            exp_set(5, 32'h00000010);
            exp_set(6, 32'h00000020);
            exp_set(31, 32'h000005a5);
            run_case(7, 0, 0, 1);
        end
    endtask

    // ---- fwd_self_increment: x1 = x1 + 1 five times back-to-back
    task t_fwd_self_increment;
        begin
            begin_case("fwd_self_increment");
            imem_w(0, 32'h00108093); //    0: addi x1, x1, 1
            imem_w(1, 32'h00108093); //    1: addi x1, x1, 1
            imem_w(2, 32'h00108093); //    2: addi x1, x1, 1
            imem_w(3, 32'h00108093); //    3: addi x1, x1, 1
            imem_w(4, 32'h00108093); //    4: addi x1, x1, 1
            imem_w(5, 32'h5a500f93); //    5: addi x31, x0, 1445
            set_reg(1, 32'h00000028);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002d);
            exp_set(31, 32'h000005a5);
            run_case(6, 0, 0, 1);
        end
    endtask

    // ---- fwd_x0_never_forwarded: results written to x0 must never be forwarded (x0 reads as 0)
    task t_fwd_x0_never_forwarded;
        begin
            begin_case("fwd_x0_never_forwarded");
            imem_w(0, 32'h00300093); //    0: addi x1, x0, 3
            imem_w(1, 32'h00108033); //    1: add x0, x1, x1
            imem_w(2, 32'h00100133); //    2: add x2, x0, x1
            imem_w(3, 32'h00700013); //    3: addi x0, x0, 7
            imem_w(4, 32'h00100193); //    4: addi x3, x0, 1
            imem_w(5, 32'h00000233); //    5: add x4, x0, x0
            imem_w(6, 32'h5a500f93); //    6: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000003);
            exp_set(2, 32'h00000003);
            exp_set(3, 32'h00000001);
            exp_set(31, 32'h000005a5);
            run_case(7, 0, 0, 1);
        end
    endtask

    // ---- fwd_shift_amount: forwarded value used as shift amount (rs2) at distances 1, 2 and 3
    task t_fwd_shift_amount;
        begin
            begin_case("fwd_shift_amount");
            imem_w(0, 32'h00400113); //    0: addi x2, x0, 4
            imem_w(1, 32'h00219233); //    1: sll x4, x3, x2
            imem_w(2, 32'h0021d2b3); //    2: srl x5, x3, x2
            imem_w(3, 32'h4021d333); //    3: sra x6, x3, x2
            imem_w(4, 32'h5a500f93); //    4: addi x31, x0, 1445
            set_reg(3, 32'hf0000001);
            set_reg(10, DBASE);
            exp_init;
            exp_set(2, 32'h00000004);
            exp_set(4, 32'h00000010);
            exp_set(5, 32'h0f000000);
            exp_set(6, 32'hff000000);
            exp_set(31, 32'h000005a5);
            run_case(5, 0, 0, 1);
        end
    endtask

    // ---- fwd_lui_addi_constant: LUI+ADDI constant building incl. negative low part
    task t_fwd_lui_addi_constant;
        begin
            begin_case("fwd_lui_addi_constant");
            imem_w(0, 32'h123450b7); //    0: lui x1, 0x12345
            imem_w(1, 32'h67808093); //    1: addi x1, x1, 1656
            imem_w(2, 32'h12345137); //    2: lui x2, 0x12345
            imem_w(3, 32'hfff10113); //    3: addi x2, x2, -1
            imem_w(4, 32'h5a500f93); //    4: addi x31, x0, 1445
            set_reg(1, 32'h0000004d);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h12345678);
            exp_set(2, 32'h12344fff);
            exp_set(31, 32'h000005a5);
            run_case(5, 0, 0, 1);
        end
    endtask

    // ---- alu_rtype_all: all ten R-type ops incl. signed/unsigned compare, shift-amount masking, wraparound
    task t_alu_rtype_all;
        begin
            begin_case("alu_rtype_all");
            imem_w(0, 32'h002085b3); //    0: add x11, x1, x2
            imem_w(1, 32'h40208633); //    1: sub x12, x1, x2
            imem_w(2, 32'h002096b3); //    2: sll x13, x1, x2
            imem_w(3, 32'h0020a733); //    3: slt x14, x1, x2
            imem_w(4, 32'h0020b7b3); //    4: sltu x15, x1, x2
            imem_w(5, 32'h0020c833); //    5: xor x16, x1, x2
            imem_w(6, 32'h0020d8b3); //    6: srl x17, x1, x2
            imem_w(7, 32'h4020d933); //    7: sra x18, x1, x2
            imem_w(8, 32'h0020e9b3); //    8: or x19, x1, x2
            imem_w(9, 32'h0020fa33); //    9: and x20, x1, x2
            imem_w(10, 32'h00112ab3); //   10: slt x21, x2, x1
            imem_w(11, 32'h00113b33); //   11: sltu x22, x2, x1
            imem_w(12, 32'h00511bb3); //   12: sll x23, x2, x5
            imem_w(13, 32'h00318c33); //   13: add x24, x3, x3
            imem_w(14, 32'h40110cb3); //   14: sub x25, x2, x1
            imem_w(15, 32'h5a500f93); //   15: addi x31, x0, 1445
            set_reg(1, 32'h8000000a);
            set_reg(2, 32'h00000005);
            set_reg(3, 32'h7ffffff0);
            set_reg(5, 32'h00000025);
            set_reg(10, DBASE);
            exp_init;
            exp_set(11, 32'h8000000f);
            exp_set(12, 32'h80000005);
            exp_set(13, 32'h00000140);
            exp_set(14, 32'h00000001);
            exp_set(16, 32'h8000000f);
            exp_set(17, 32'h04000000);
            exp_set(18, 32'hfc000000);
            exp_set(19, 32'h8000000f);
            exp_set(22, 32'h00000001);
            exp_set(23, 32'h000000a0);
            exp_set(24, 32'hffffffe0);
            exp_set(25, 32'h7ffffffb);
            exp_set(31, 32'h000005a5);
            run_case(16, 0, 0, 1);
        end
    endtask

    // ---- alu_itype_all: all nine I-type ALU ops incl. negative immediates and shift extremes
    task t_alu_itype_all;
        begin
            begin_case("alu_itype_all");
            imem_w(0, 32'hfff08593); //    0: addi x11, x1, -1
            imem_w(1, 32'h0050a613); //    1: slti x12, x1, 5
            imem_w(2, 32'h0050b693); //    2: sltiu x13, x1, 5
            imem_w(3, 32'hfff0c713); //    3: xori x14, x1, -1
            imem_w(4, 32'h0f00e793); //    4: ori x15, x1, 240
            imem_w(5, 32'h7ff0f813); //    5: andi x16, x1, 2047
            imem_w(6, 32'hff00f893); //    6: andi x17, x1, -16
            imem_w(7, 32'h01f11913); //    7: slli x18, x2, 31
            imem_w(8, 32'h01f0d993); //    8: srli x19, x1, 31
            imem_w(9, 32'h41f0da13); //    9: srai x20, x1, 31
            imem_w(10, 32'h4040da93); //   10: srai x21, x1, 4
            imem_w(11, 32'h0040db13); //   11: srli x22, x1, 4
            imem_w(12, 32'hfff13b93); //   12: sltiu x23, x2, -1
            imem_w(13, 32'hfff0ac13); //   13: slti x24, x1, -1
            imem_w(14, 32'h5a500f93); //   14: addi x31, x0, 1445
            set_reg(1, 32'h8000000a);
            set_reg(2, 32'h00000005);
            set_reg(10, DBASE);
            exp_init;
            exp_set(11, 32'h80000009);
            exp_set(12, 32'h00000001);
            exp_set(14, 32'h7ffffff5);
            exp_set(15, 32'h800000fa);
            exp_set(16, 32'h0000000a);
            exp_set(17, 32'h80000000);
            exp_set(18, 32'h80000000);
            exp_set(19, 32'h00000001);
            exp_set(20, 32'hffffffff);
            exp_set(21, 32'hf8000000);
            exp_set(22, 32'h08000000);
            exp_set(23, 32'h00000001);
            exp_set(24, 32'h00000001);
            exp_set(31, 32'h000005a5);
            run_case(15, 0, 0, 1);
        end
    endtask

    // ---- alu_upper_immediates: LUI and AUIPC (incl. negative upper immediate and PC-relative value)
    task t_alu_upper_immediates;
        begin
            begin_case("alu_upper_immediates");
            imem_w(0, 32'hfffff0b7); //    0: lui x1, 0xfffff
            imem_w(1, 32'h80000137); //    1: lui x2, 0x80000
            imem_w(2, 32'h00000197); //    2: auipc x3, 0x0
            imem_w(3, 32'h00001217); //    3: auipc x4, 0x1
            imem_w(4, 32'hfffff297); //    4: auipc x5, 0xfffff
            imem_w(5, 32'h5a500f93); //    5: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'hfffff000);
            exp_set(2, 32'h80000000);
            exp_set(3, 32'h00000008);
            exp_set(4, 32'h0000100c);
            exp_set(5, 32'hfffff010);
            exp_set(31, 32'h000005a5);
            run_case(6, 0, 0, 1);
        end
    endtask

    // ---- auipc_after_taken_jump: AUIPC must see the correct PC after a redirect
    task t_auipc_after_taken_jump;
        begin
            begin_case("auipc_after_taken_jump");
            imem_w(0, 32'h0080006f); //    0: jal x0, +8 -> idx 2
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000117); //    2: auipc x2, 0x0
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(2, 32'h00000008);
            exp_set(31, 32'h000005a5);
            run_case(3, 0, 1, 1);
        end
    endtask

    // ---- mem_sw_lw_adjacent: SW immediately followed by LW of the same address
    task t_mem_sw_lw_adjacent;
        begin
            begin_case("mem_sw_lw_adjacent");
            imem_w(0, 32'h12300093); //    0: addi x1, x0, 291
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00152023); //    3: sw x1, 0(x10)
            imem_w(4, 32'h00052103); //    4: lw x2, 0(x10)
            imem_w(5, 32'h00000013); //    5: addi x0, x0, 0
            imem_w(6, 32'h00000013); //    6: addi x0, x0, 0
            imem_w(7, 32'h5a500f93); //    7: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000123);
            exp_set(2, 32'h00000123);
            exp_set(31, 32'h000005a5);
            run_case(8, 0, 0, 1);
        end
    endtask

    // ---- mem_offsets_signed: S/I-type offsets with bits above [4:0] set, positive and negative
    task t_mem_offsets_signed;
        begin
            begin_case("mem_offsets_signed");
            imem_w(0, 32'h01100093); //    0: addi x1, x0, 17
            imem_w(1, 32'h02200113); //    1: addi x2, x0, 34
            imem_w(2, 32'h01050593); //    2: addi x11, x10, 16
            imem_w(3, 32'h04050613); //    3: addi x12, x10, 64
            imem_w(4, 32'h00000013); //    4: addi x0, x0, 0
            imem_w(5, 32'h00000013); //    5: addi x0, x0, 0
            imem_w(6, 32'hfe15ae23); //    6: sw x1, -4(x11)
            imem_w(7, 32'hfe25ac23); //    7: sw x2, -8(x11)
            imem_w(8, 32'h02152223); //    8: sw x1, 36(x10)
            imem_w(9, 32'hfc262e23); //    9: sw x2, -36(x12)
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h00c52183); //   11: lw x3, 12(x10)
            imem_w(12, 32'h00852203); //   12: lw x4, 8(x10)
            imem_w(13, 32'hffc5a283); //   13: lw x5, -4(x11)
            imem_w(14, 32'hff85a303); //   14: lw x6, -8(x11)
            imem_w(15, 32'h02452383); //   15: lw x7, 36(x10)
            imem_w(16, 32'hfdc62403); //   16: lw x8, -36(x12)
            imem_w(17, 32'h01c52483); //   17: lw x9, 28(x10)
            imem_w(18, 32'h5a500f93); //   18: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000011);
            exp_set(2, 32'h00000022);
            exp_set(3, 32'h00000011);
            exp_set(4, 32'h00000022);
            exp_set(5, 32'h00000011);
            exp_set(6, 32'h00000022);
            exp_set(7, 32'h00000011);
            exp_set(8, 32'h00000022);
            exp_set(9, 32'h00000022);
            exp_set(11, DBASE + 32'h00000010);
            exp_set(12, DBASE + 32'h00000040);
            exp_set(31, 32'h000005a5);
            run_case(19, 0, 0, 1);
        end
    endtask

    // ---- mem_subword_loads: LB/LBU/LH/LHU sign- and zero-extension at every byte lane
    task t_mem_subword_loads;
        begin
            begin_case("mem_subword_loads");
            imem_w(0, 32'h8081f0b7); //    0: lui x1, 0x8081f
            imem_w(1, 32'h2f308093); //    1: addi x1, x1, 755
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00050103); //    5: lb x2, 0(x10)
            imem_w(6, 32'h00054183); //    6: lbu x3, 0(x10)
            imem_w(7, 32'h00350203); //    7: lb x4, 3(x10)
            imem_w(8, 32'h00354283); //    8: lbu x5, 3(x10)
            imem_w(9, 32'h00051303); //    9: lh x6, 0(x10)
            imem_w(10, 32'h00055383); //   10: lhu x7, 0(x10)
            imem_w(11, 32'h00251403); //   11: lh x8, 2(x10)
            imem_w(12, 32'h00255483); //   12: lhu x9, 2(x10)
            imem_w(13, 32'h00150583); //   13: lb x11, 1(x10)
            imem_w(14, 32'h00250603); //   14: lb x12, 2(x10)
            imem_w(15, 32'h5a500f93); //   15: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h8081f2f3);
            exp_set(2, 32'hfffffff3);
            exp_set(3, 32'h000000f3);
            exp_set(4, 32'hffffff80);
            exp_set(5, 32'h00000080);
            exp_set(6, 32'hfffff2f3);
            exp_set(7, 32'h0000f2f3);
            exp_set(8, 32'hffff8081);
            exp_set(9, 32'h00008081);
            exp_set(11, 32'hfffffff2);
            exp_set(12, 32'hffffff81);
            exp_set(31, 32'h000005a5);
            run_case(16, 0, 0, 1);
        end
    endtask

    // ---- mem_subword_stores: SB/SH write only their lanes (upper register bits must not leak into memory)
    task t_mem_subword_stores;
        begin
            begin_case("mem_subword_stores");
            imem_w(0, 32'h112230b7); //    0: lui x1, 0x11223
            imem_w(1, 32'h34408093); //    1: addi x1, x1, 836
            imem_w(2, 32'hfffff1b7); //    2: lui x3, 0xfffff
            imem_w(3, 32'h7bc18193); //    3: addi x3, x3, 1980
            imem_w(4, 32'hfaa00113); //    4: addi x2, x0, -86
            imem_w(5, 32'h05c00293); //    5: addi x5, x0, 92
            imem_w(6, 32'h00000013); //    6: addi x0, x0, 0
            imem_w(7, 32'h00000013); //    7: addi x0, x0, 0
            imem_w(8, 32'h00152023); //    8: sw x1, 0(x10)
            imem_w(9, 32'h002500a3); //    9: sb x2, 1(x10)
            imem_w(10, 32'h00351123); //   10: sh x3, 2(x10)
            imem_w(11, 32'h00550023); //   11: sb x5, 0(x10)
            imem_w(12, 32'h00052203); //   12: lw x4, 0(x10)
            imem_w(13, 32'h5a500f93); //   13: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h11223344);
            exp_set(2, 32'hffffffaa);
            exp_set(3, 32'hfffff7bc);
            exp_set(4, 32'hf7bcaa5c);
            exp_set(5, 32'h0000005c);
            exp_set(31, 32'h000005a5);
            run_case(14, 0, 0, 1);
        end
    endtask

    // ---- mem_wrong_path_store_squashed: a store in the shadow of a taken branch must not reach memory
    task t_mem_wrong_path_store_squashed;
        begin
            begin_case("mem_wrong_path_store_squashed");
            imem_w(0, 32'h05500093); //    0: addi x1, x0, 85
            imem_w(1, 32'h06600113); //    1: addi x2, x0, 102
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00000663); //    5: beq x0, x0, +12 -> idx 8
            imem_w(6, 32'h00252023); //    6: sw x2, 0(x10)
            imem_w(7, 32'h00100193); //    7: addi x3, x0, 1
            imem_w(8, 32'h00052203); //    8: lw x4, 0(x10)
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000055);
            exp_set(2, 32'h00000066);
            exp_set(4, 32'h00000055);
            exp_set(31, 32'h000005a5);
            run_case(10, 0, 1, 1);
        end
    endtask

    // ---- lu_rs1_dist1: LW then ADDI on rs1: 1 stall; stale x3 would give 0x67
    task t_lu_rs1_dist1;
        begin
            begin_case("lu_rs1_dist1");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00118213); //    7: addi x4, x3, 1
            imem_w(8, 32'h00000013); //    8: addi x0, x0, 0
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h5a500f93); //   10: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000002b);
            exp_set(31, 32'h000005a5);
            run_case(11, 1, 0, 1);
        end
    endtask

    // ---- lu_rs2_dist1: LW then ADD using it as rs2: 1 stall
    task t_lu_rs2_dist1;
        begin
            begin_case("lu_rs2_dist1");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00452183); //    6: lw x3, 4(x10)
            imem_w(7, 32'h00328233); //    7: add x4, x5, x3
            imem_w(8, 32'h00000013); //    8: addi x0, x0, 0
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h5a500f93); //   10: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(5, 32'h00000064);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000001c);
            exp_set(4, 32'h00000080);
            exp_set(31, 32'h000005a5);
            run_case(11, 1, 0, 1);
        end
    endtask

    // ---- lu_both_operands: LW then ADD x3,x3: 1 stall (not 2)
    task t_lu_both_operands;
        begin
            begin_case("lu_both_operands");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00318233); //    7: add x4, x3, x3
            imem_w(8, 32'h00000013); //    8: addi x0, x0, 0
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h5a500f93); //   10: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h00000054);
            exp_set(31, 32'h000005a5);
            run_case(11, 1, 0, 1);
        end
    endtask

    // ---- lu_dist2_nop: one NOP between LW and use: forwarded from MEM/WB, 0 stalls
    task t_lu_dist2_nop;
        begin
            begin_case("lu_dist2_nop");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00000013); //    7: addi x0, x0, 0
            imem_w(8, 32'h00118213); //    8: addi x4, x3, 1
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000002b);
            exp_set(31, 32'h000005a5);
            run_case(12, 0, 0, 1);
        end
    endtask

    // ---- lu_dist2_independent_instr: one independent instruction between LW and use: 0 stalls
    task t_lu_dist2_independent_instr;
        begin
            begin_case("lu_dist2_independent_instr");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00100293); //    7: addi x5, x0, 1
            imem_w(8, 32'h00118213); //    8: addi x4, x3, 1
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000002b);
            exp_set(5, 32'h00000001);
            exp_set(31, 32'h000005a5);
            run_case(12, 0, 0, 1);
        end
    endtask

    // ---- lu_dist3: two NOPs between LW and use: 0 stalls (regfile path)
    task t_lu_dist3;
        begin
            begin_case("lu_dist3");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00000013); //    7: addi x0, x0, 0
            imem_w(8, 32'h00000013); //    8: addi x0, x0, 0
            imem_w(9, 32'h00118213); //    9: addi x4, x3, 1
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h00000013); //   11: addi x0, x0, 0
            imem_w(12, 32'h5a500f93); //   12: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000002b);
            exp_set(31, 32'h000005a5);
            run_case(13, 0, 0, 1);
        end
    endtask

    // ---- lu_two_loads_then_use: older load at dist 2 (forward) and newer load at dist 1 (stall) feed one ADD
    task t_lu_two_loads_then_use;
        begin
            begin_case("lu_two_loads_then_use");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00452203); //    7: lw x4, 4(x10)
            imem_w(8, 32'h004182b3); //    8: add x5, x3, x4
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(4, 32'h00000077);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000001c);
            exp_set(5, 32'h00000046);
            exp_set(31, 32'h000005a5);
            run_case(12, 1, 0, 1);
        end
    endtask

    // ---- lu_chain: load-use stall followed by an ALU chain
    task t_lu_chain;
        begin
            begin_case("lu_chain");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00118213); //    7: addi x4, x3, 1
            imem_w(8, 32'h00120293); //    8: addi x5, x4, 1
            imem_w(9, 32'h00128313); //    9: addi x6, x5, 1
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h00000013); //   11: addi x0, x0, 0
            imem_w(12, 32'h5a500f93); //   12: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000002b);
            exp_set(5, 32'h0000002c);
            exp_set(6, 32'h0000002d);
            exp_set(31, 32'h000005a5);
            run_case(13, 1, 0, 1);
        end
    endtask

    // ---- lu_same_dest_newest_wins: two loads to x3 back-to-back, consumer must see the second one
    task t_lu_same_dest_newest_wins;
        begin
            begin_case("lu_same_dest_newest_wins");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00452183); //    7: lw x3, 4(x10)
            imem_w(8, 32'h00018233); //    8: add x4, x3, x0
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000001c);
            exp_set(4, 32'h0000001c);
            exp_set(31, 32'h000005a5);
            run_case(12, 1, 0, 1);
        end
    endtask

    // ---- lu_store_data: load result forwarded into a store data operand (timing not asserted)
    task t_lu_store_data;
        begin
            begin_case("lu_store_data");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00352423); //    7: sw x3, 8(x10)
            imem_w(8, 32'h00852203); //    8: lw x4, 8(x10)
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000002a);
            exp_set(31, 32'h000005a5);
            run_case(12, 0, 0, 0);
        end
    endtask

    // ---- lu_store_address: load result used as the base address of a store: 1 stall
    task t_lu_store_address;
        begin
            begin_case("lu_store_address");
            imem_w(0, 32'h01050093); //    0: addi x1, x10, 16
            imem_w(1, 32'h03c00113); //    1: addi x2, x0, 60
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00000013); //    5: addi x0, x0, 0
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h0021a023); //    7: sw x2, 0(x3)
            imem_w(8, 32'h01052203); //    8: lw x4, 16(x10)
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, DBASE + 32'h00000010);
            exp_set(2, 32'h0000003c);
            exp_set(3, DBASE + 32'h00000010);
            exp_set(4, 32'h0000003c);
            exp_set(31, 32'h000005a5);
            run_case(12, 1, 0, 1);
        end
    endtask

    // ---- lu_pointer_chase: LW whose address comes from the previous LW: 1 stall
    task t_lu_pointer_chase;
        begin
            begin_case("lu_pointer_chase");
            imem_w(0, 32'h01050093); //    0: addi x1, x10, 16
            imem_w(1, 32'h04d00113); //    1: addi x2, x0, 77
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252823); //    5: sw x2, 16(x10)
            imem_w(6, 32'h00000013); //    6: addi x0, x0, 0
            imem_w(7, 32'h00052183); //    7: lw x3, 0(x10)
            imem_w(8, 32'h0001a203); //    8: lw x4, 0(x3)
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, DBASE + 32'h00000010);
            exp_set(2, 32'h0000004d);
            exp_set(3, DBASE + 32'h00000010);
            exp_set(4, 32'h0000004d);
            exp_set(31, 32'h000005a5);
            run_case(12, 1, 0, 1);
        end
    endtask

    // ---- lu_x0_destination: LW x0 must not forward loaded data (timing not asserted: x0 hazards are design-specific)
    task t_lu_x0_destination;
        begin
            begin_case("lu_x0_destination");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052003); //    6: lw x0, 0(x10)
            imem_w(7, 32'h000002b3); //    7: add x5, x0, x0
            imem_w(8, 32'h00100313); //    8: addi x6, x0, 1
            imem_w(9, 32'h00000013); //    9: addi x0, x0, 0
            imem_w(10, 32'h00000013); //   10: addi x0, x0, 0
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(6, 32'h00000001);
            exp_set(31, 32'h000005a5);
            run_case(12, 0, 0, 0);
        end
    endtask

    // ---- alu_beq_rs2_dist1: addi x5 immediately before beq x4,x5 (taken); stale x5=99 would not branch
    task t_alu_beq_rs2_dist1;
        begin
            begin_case("alu_beq_rs2_dist1");
            imem_w(0, 32'h01800293); //    0: addi x5, x0, 24
            imem_w(1, 32'h00520463); //    1: beq x4, x5, +8 -> idx 3
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(4, 32'h00000018);
            set_reg(5, 32'h00000063);
            set_reg(10, DBASE);
            exp_init;
            exp_set(5, 32'h00000018);
            exp_set(31, 32'h000005a5);
            run_case(3, 1, 1, 1);
        end
    endtask

    // ---- alu_beq_rs1_dist1: producer feeds rs1 of the branch
    task t_alu_beq_rs1_dist1;
        begin
            begin_case("alu_beq_rs1_dist1");
            imem_w(0, 32'h01800213); //    0: addi x4, x0, 24
            imem_w(1, 32'h00520463); //    1: beq x4, x5, +8 -> idx 3
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(4, 32'h00000063);
            set_reg(5, 32'h00000018);
            set_reg(10, DBASE);
            exp_init;
            exp_set(4, 32'h00000018);
            exp_set(31, 32'h000005a5);
            run_case(3, 1, 1, 1);
        end
    endtask

    // ---- alu_bne_dist1_not_taken: producer makes operands equal -> bne NOT taken (stale value would take it)
    task t_alu_bne_dist1_not_taken;
        begin
            begin_case("alu_bne_dist1_not_taken");
            imem_w(0, 32'h01300413); //    0: addi x8, x0, 19
            imem_w(1, 32'h00839463); //    1: bne x7, x8, +8 -> idx 3
            imem_w(2, 32'h00100a93); //    2: addi x21, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(7, 32'h00000013);
            set_reg(8, 32'h00000000);
            set_reg(10, DBASE);
            exp_init;
            exp_set(8, 32'h00000013);
            exp_set(21, 32'h00000001);
            exp_set(31, 32'h000005a5);
            run_case(4, 1, 0, 1);
        end
    endtask

    // ---- alu_blt_dist1_signed: fresh -5 < 3 signed -> taken; stale 100 would not
    task t_alu_blt_dist1_signed;
        begin
            begin_case("alu_blt_dist1_signed");
            imem_w(0, 32'hffb00213); //    0: addi x4, x0, -5
            imem_w(1, 32'h00524463); //    1: blt x4, x5, +8 -> idx 3
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(4, 32'h00000064);
            set_reg(5, 32'h00000003);
            set_reg(10, DBASE);
            exp_init;
            exp_set(4, 32'hfffffffb);
            exp_set(31, 32'h000005a5);
            run_case(3, 1, 1, 1);
        end
    endtask

    // ---- alu_bltu_dist1_unsigned: fresh 0xFFFFFFFB <u 3 is false -> not taken; stale 0 would take it
    task t_alu_bltu_dist1_unsigned;
        begin
            begin_case("alu_bltu_dist1_unsigned");
            imem_w(0, 32'hffb00213); //    0: addi x4, x0, -5
            imem_w(1, 32'h00526463); //    1: bltu x4, x5, +8 -> idx 3
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(4, 32'h00000000);
            set_reg(5, 32'h00000003);
            set_reg(10, DBASE);
            exp_init;
            exp_set(4, 32'hfffffffb);
            exp_set(20, 32'h00000001);
            exp_set(31, 32'h000005a5);
            run_case(4, 1, 0, 1);
        end
    endtask

    // ---- alu_bge_dist1: fresh 7 >= 3 taken; stale -1 would not
    task t_alu_bge_dist1;
        begin
            begin_case("alu_bge_dist1");
            imem_w(0, 32'h00700213); //    0: addi x4, x0, 7
            imem_w(1, 32'h00525463); //    1: bge x4, x5, +8 -> idx 3
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(4, 32'hffffffff);
            set_reg(5, 32'h00000003);
            set_reg(10, DBASE);
            exp_init;
            exp_set(4, 32'h00000007);
            exp_set(31, 32'h000005a5);
            run_case(3, 1, 1, 1);
        end
    endtask

    // ---- alu_bgeu_dist1: fresh 0xFFFFFFFF >=u 3 taken; stale 0 would not
    task t_alu_bgeu_dist1;
        begin
            begin_case("alu_bgeu_dist1");
            imem_w(0, 32'hfff00213); //    0: addi x4, x0, -1
            imem_w(1, 32'h00527463); //    1: bgeu x4, x5, +8 -> idx 3
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(4, 32'h00000000);
            set_reg(5, 32'h00000003);
            set_reg(10, DBASE);
            exp_init;
            exp_set(4, 32'hffffffff);
            exp_set(31, 32'h000005a5);
            run_case(3, 1, 1, 1);
        end
    endtask

    // ---- alu_branch_both_operands: rs1 from dist 2, rs2 from dist 1; equal only if both are fresh
    task t_alu_branch_both_operands;
        begin
            begin_case("alu_branch_both_operands");
            imem_w(0, 32'h00700213); //    0: addi x4, x0, 7
            imem_w(1, 32'h00700293); //    1: addi x5, x0, 7
            imem_w(2, 32'h00520463); //    2: beq x4, x5, +8 -> idx 4
            imem_w(3, 32'h00100a13); //    3: addi x20, x0, 1
            imem_w(4, 32'h5a500f93); //    4: addi x31, x0, 1445
            set_reg(4, 32'h00000063);
            set_reg(5, 32'h00000058);
            set_reg(10, DBASE);
            exp_init;
            exp_set(4, 32'h00000007);
            exp_set(5, 32'h00000007);
            exp_set(31, 32'h000005a5);
            run_case(4, 1, 1, 1);
        end
    endtask

    // ---- alu_branch_dist2: one instruction gap: forwarded EX/MEM -> ID, 0 stalls
    task t_alu_branch_dist2;
        begin
            begin_case("alu_branch_dist2");
            imem_w(0, 32'h01800293); //    0: addi x5, x0, 24
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00520463); //    2: beq x4, x5, +8 -> idx 4
            imem_w(3, 32'h00100a13); //    3: addi x20, x0, 1
            imem_w(4, 32'h5a500f93); //    4: addi x31, x0, 1445
            set_reg(4, 32'h00000018);
            set_reg(5, 32'h00000063);
            set_reg(10, DBASE);
            exp_init;
            exp_set(5, 32'h00000018);
            exp_set(31, 32'h000005a5);
            run_case(4, 0, 1, 1);
        end
    endtask

    // ---- alu_branch_dist3: two instruction gap: MEM/WB -> ID, 0 stalls
    task t_alu_branch_dist3;
        begin
            begin_case("alu_branch_dist3");
            imem_w(0, 32'h01800293); //    0: addi x5, x0, 24
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00520463); //    3: beq x4, x5, +8 -> idx 5
            imem_w(4, 32'h00100a13); //    4: addi x20, x0, 1
            imem_w(5, 32'h5a500f93); //    5: addi x31, x0, 1445
            set_reg(4, 32'h00000018);
            set_reg(5, 32'h00000063);
            set_reg(10, DBASE);
            exp_init;
            exp_set(5, 32'h00000018);
            exp_set(31, 32'h000005a5);
            run_case(5, 0, 1, 1);
        end
    endtask

    // ---- load_branch_dist1_taken: LW then beq on the loaded value: 2 stalls + flush
    task t_load_branch_dist1_taken;
        begin
            begin_case("load_branch_dist1_taken");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052283); //    6: lw x5, 0(x10)
            imem_w(7, 32'h00520463); //    7: beq x4, x5, +8 -> idx 9
            imem_w(8, 32'h00100a13); //    8: addi x20, x0, 1
            imem_w(9, 32'h5a500f93); //    9: addi x31, x0, 1445
            set_reg(4, 32'h0000002a);
            set_reg(5, 32'h00000063);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(5, 32'h0000002a);
            exp_set(31, 32'h000005a5);
            run_case(9, 2, 1, 1);
        end
    endtask

    // ---- load_branch_dist1_not_taken: LW then beq, not taken: 2 stalls, fall-through executes
    task t_load_branch_dist1_not_taken;
        begin
            begin_case("load_branch_dist1_not_taken");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00452283); //    6: lw x5, 4(x10)
            imem_w(7, 32'h00520463); //    7: beq x4, x5, +8 -> idx 9
            imem_w(8, 32'h00100a93); //    8: addi x21, x0, 1
            imem_w(9, 32'h5a500f93); //    9: addi x31, x0, 1445
            set_reg(4, 32'h0000002a);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(5, 32'h0000001c);
            exp_set(21, 32'h00000001);
            exp_set(31, 32'h000005a5);
            run_case(10, 2, 0, 1);
        end
    endtask

    // ---- load_branch_dist2: LW, one NOP, beq: 1 stall (load data not ready in EX/MEM)
    task t_load_branch_dist2;
        begin
            begin_case("load_branch_dist2");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052283); //    6: lw x5, 0(x10)
            imem_w(7, 32'h00000013); //    7: addi x0, x0, 0
            imem_w(8, 32'h00520463); //    8: beq x4, x5, +8 -> idx 10
            imem_w(9, 32'h00100a13); //    9: addi x20, x0, 1
            imem_w(10, 32'h5a500f93); //   10: addi x31, x0, 1445
            set_reg(4, 32'h0000002a);
            set_reg(5, 32'h00000063);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(5, 32'h0000002a);
            exp_set(31, 32'h000005a5);
            run_case(10, 1, 1, 1);
        end
    endtask

    // ---- load_branch_dist3: LW, two NOPs, beq: 0 stalls
    task t_load_branch_dist3;
        begin
            begin_case("load_branch_dist3");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052283); //    6: lw x5, 0(x10)
            imem_w(7, 32'h00000013); //    7: addi x0, x0, 0
            imem_w(8, 32'h00000013); //    8: addi x0, x0, 0
            imem_w(9, 32'h00520463); //    9: beq x4, x5, +8 -> idx 11
            imem_w(10, 32'h00100a13); //   10: addi x20, x0, 1
            imem_w(11, 32'h5a500f93); //   11: addi x31, x0, 1445
            set_reg(4, 32'h0000002a);
            set_reg(5, 32'h00000063);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(5, 32'h0000002a);
            exp_set(31, 32'h000005a5);
            run_case(11, 0, 1, 1);
        end
    endtask

    // ---- branch_condition_matrix: x1=10 x2=20 x3=-1: taken / not-taken / equal for all six conditions, signed and unsigned disagree
    task t_branch_condition_matrix;
        begin
            begin_case("branch_condition_matrix");
            imem_w(0, 32'h00108463); //    0: beq x1, x1, +8 -> idx 2
            imem_w(1, 32'h00100593); //    1: addi x11, x0, 1
            imem_w(2, 32'h00208463); //    2: beq x1, x2, +8 -> idx 4
            imem_w(3, 32'h00200613); //    3: addi x12, x0, 2
            imem_w(4, 32'h00209463); //    4: bne x1, x2, +8 -> idx 6
            imem_w(5, 32'h00300693); //    5: addi x13, x0, 3
            imem_w(6, 32'h00109463); //    6: bne x1, x1, +8 -> idx 8
            imem_w(7, 32'h00400713); //    7: addi x14, x0, 4
            imem_w(8, 32'h0011c463); //    8: blt x3, x1, +8 -> idx 10
            imem_w(9, 32'h00500793); //    9: addi x15, x0, 5
            imem_w(10, 32'h0030c463); //   10: blt x1, x3, +8 -> idx 12
            imem_w(11, 32'h00600813); //   11: addi x16, x0, 6
            imem_w(12, 32'h0010c463); //   12: blt x1, x1, +8 -> idx 14
            imem_w(13, 32'h00700893); //   13: addi x17, x0, 7
            imem_w(14, 32'h0030e463); //   14: bltu x1, x3, +8 -> idx 16
            imem_w(15, 32'h00800913); //   15: addi x18, x0, 8
            imem_w(16, 32'h0011e463); //   16: bltu x3, x1, +8 -> idx 18
            imem_w(17, 32'h00900993); //   17: addi x19, x0, 9
            imem_w(18, 32'h0010e463); //   18: bltu x1, x1, +8 -> idx 20
            imem_w(19, 32'h00a00a13); //   19: addi x20, x0, 10
            imem_w(20, 32'h0030d463); //   20: bge x1, x3, +8 -> idx 22
            imem_w(21, 32'h00b00a93); //   21: addi x21, x0, 11
            imem_w(22, 32'h0011d463); //   22: bge x3, x1, +8 -> idx 24
            imem_w(23, 32'h00c00b13); //   23: addi x22, x0, 12
            imem_w(24, 32'h0010d463); //   24: bge x1, x1, +8 -> idx 26
            imem_w(25, 32'h00d00b93); //   25: addi x23, x0, 13
            imem_w(26, 32'h0011f463); //   26: bgeu x3, x1, +8 -> idx 28
            imem_w(27, 32'h00e00c13); //   27: addi x24, x0, 14
            imem_w(28, 32'h0030f463); //   28: bgeu x1, x3, +8 -> idx 30
            imem_w(29, 32'h00f00c93); //   29: addi x25, x0, 15
            imem_w(30, 32'h0010f463); //   30: bgeu x1, x1, +8 -> idx 32
            imem_w(31, 32'h01000d13); //   31: addi x26, x0, 16
            imem_w(32, 32'h5a500f93); //   32: addi x31, x0, 1445
            set_reg(1, 32'h0000000a);
            set_reg(2, 32'h00000014);
            set_reg(3, 32'hffffffff);
            set_reg(10, DBASE);
            exp_init;
            exp_set(12, 32'h00000002);
            exp_set(14, 32'h00000004);
            exp_set(16, 32'h00000006);
            exp_set(17, 32'h00000007);
            exp_set(19, 32'h00000009);
            exp_set(20, 32'h0000000a);
            exp_set(22, 32'h0000000c);
            exp_set(25, 32'h0000000f);
            exp_set(31, 32'h000005a5);
            run_case(25, 0, 8, 1);
        end
    endtask

    // ---- branch_far_forward_backward: branch offsets with imm[11] set (+0x800) and a large negative offset
    task t_branch_far_forward_backward;
        begin
            begin_case("branch_far_forward_backward");
            imem_w(0, 32'h000000e3); //    0: beq x0, x0, +2048 -> idx 512
            imem_w(1, 32'h00100a13); //    1: addi x20, x0, 1
            imem_w(2, 32'h00600313); //    2: addi x6, x0, 6
            imem_w(3, 32'h0080006f); //    3: jal x0, +8 -> idx 5
            imem_w(4, 32'h00100a93); //    4: addi x21, x0, 1
            imem_w(5, 32'h5a500f93); //    5: addi x31, x0, 1445
            imem_w(512, 32'h00500293); //  512: addi x5, x0, 5
            imem_w(513, 32'h800292e3); //  513: bne x5, x0, -2044 -> idx 2
            imem_w(514, 32'h00100b13); //  514: addi x22, x0, 1
            set_reg(10, DBASE);
            exp_init;
            exp_set(5, 32'h00000005);
            exp_set(6, 32'h00000006);
            exp_set(31, 32'h000005a5);
            run_case(6, 1, 3, 1);
        end
    endtask

    // ---- jal_link_and_flush: JAL writes PC+4 and squashes the next fetch
    task t_jal_link_and_flush;
        begin
            begin_case("jal_link_and_flush");
            imem_w(0, 32'h008000ef); //    0: jal x1, +8 -> idx 2
            imem_w(1, 32'h00100a13); //    1: addi x20, x0, 1
            imem_w(2, 32'h5a500f93); //    2: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000004);
            exp_set(31, 32'h000005a5);
            run_case(2, 0, 1, 1);
        end
    endtask

    // ---- jal_rd_x0: JAL x0 must not write the register file
    task t_jal_rd_x0;
        begin
            begin_case("jal_rd_x0");
            imem_w(0, 32'h0080006f); //    0: jal x0, +8 -> idx 2
            imem_w(1, 32'h00100a13); //    1: addi x20, x0, 1
            imem_w(2, 32'h5a500f93); //    2: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(31, 32'h000005a5);
            run_case(2, 0, 1, 1);
        end
    endtask

    // ---- jal_chain: three consecutive JALs, each squashing the following fetch
    task t_jal_chain;
        begin
            begin_case("jal_chain");
            imem_w(0, 32'h008000ef); //    0: jal x1, +8 -> idx 2
            imem_w(1, 32'h00100a13); //    1: addi x20, x0, 1
            imem_w(2, 32'h0080016f); //    2: jal x2, +8 -> idx 4
            imem_w(3, 32'h00100a93); //    3: addi x21, x0, 1
            imem_w(4, 32'h008001ef); //    4: jal x3, +8 -> idx 6
            imem_w(5, 32'h00100b13); //    5: addi x22, x0, 1
            imem_w(6, 32'h5a500f93); //    6: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000004);
            exp_set(2, 32'h0000000c);
            exp_set(3, 32'h00000014);
            exp_set(31, 32'h000005a5);
            run_case(4, 0, 3, 1);
        end
    endtask

    // ---- jal_far_forward_backward: JAL +0x800 and -0x800 (imm[11] and sign bits)
    task t_jal_far_forward_backward;
        begin
            begin_case("jal_far_forward_backward");
            imem_w(0, 32'h001000ef); //    0: jal x1, +2048 -> idx 512
            imem_w(1, 32'h00600313); //    1: addi x6, x0, 6
            imem_w(2, 32'h0040006f); //    2: jal x0, +4 -> idx 3
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            imem_w(512, 32'h00500293); //  512: addi x5, x0, 5
            imem_w(513, 32'h801ff16f); //  513: jal x2, -2048 -> idx 1
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000004);
            exp_set(2, 32'h00000808);
            exp_set(5, 32'h00000005);
            exp_set(6, 32'h00000006);
            exp_set(31, 32'h000005a5);
            run_case(6, 0, 3, 1);
        end
    endtask

    // ---- jalr_basic_link: JALR with the target built 3 instructions earlier; link = PC+4
    task t_jalr_basic_link;
        begin
            begin_case("jalr_basic_link");
            imem_w(0, 32'h01400293); //    0: addi x5, x0, 20
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h000280e7); //    3: jalr x1, 0(x5)
            imem_w(4, 32'h00100a13); //    4: addi x20, x0, 1
            imem_w(5, 32'h5a500f93); //    5: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000010);
            exp_set(5, 32'h00000014);
            exp_set(31, 32'h000005a5);
            run_case(5, 0, 1, 1);
        end
    endtask

    // ---- jalr_lsb_cleared: target with bit 0 set: JALR must clear it (auipc at the target exposes a wrong PC)
    task t_jalr_lsb_cleared;
        begin
            begin_case("jalr_lsb_cleared");
            imem_w(0, 32'h01500293); //    0: addi x5, x0, 21
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h000280e7); //    3: jalr x1, 0(x5)
            imem_w(4, 32'h00100a13); //    4: addi x20, x0, 1
            imem_w(5, 32'h00000317); //    5: auipc x6, 0x0
            imem_w(6, 32'h5a500f93); //    6: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000010);
            exp_set(5, 32'h00000015);
            exp_set(6, 32'h00000014);
            exp_set(31, 32'h000005a5);
            run_case(6, 0, 1, 1);
        end
    endtask

    // ---- jalr_imm_offsets: positive and negative JALR immediates
    task t_jalr_imm_offsets;
        begin
            begin_case("jalr_imm_offsets");
            imem_w(0, 32'h01000293); //    0: addi x5, x0, 16
            imem_w(1, 32'h02800313); //    1: addi x6, x0, 40
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h008280e7); //    4: jalr x1, 8(x5)
            imem_w(5, 32'h00100a13); //    5: addi x20, x0, 1
            imem_w(6, 32'hff830167); //    6: jalr x2, -8(x6)
            imem_w(7, 32'h00100a93); //    7: addi x21, x0, 1
            imem_w(8, 32'h5a500f93); //    8: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000014);
            exp_set(2, 32'h0000001c);
            exp_set(5, 32'h00000010);
            exp_set(6, 32'h00000028);
            exp_set(31, 32'h000005a5);
            run_case(7, 0, 2, 1);
        end
    endtask

    // ---- jalr_rd_equals_rs1: jalr x5,0(x5): target from old x5, link written to x5
    task t_jalr_rd_equals_rs1;
        begin
            begin_case("jalr_rd_equals_rs1");
            imem_w(0, 32'h01400293); //    0: addi x5, x0, 20
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h000282e7); //    3: jalr x5, 0(x5)
            imem_w(4, 32'h00100a13); //    4: addi x20, x0, 1
            imem_w(5, 32'h5a500f93); //    5: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(5, 32'h00000010);
            exp_set(31, 32'h000005a5);
            run_case(5, 0, 1, 1);
        end
    endtask

    // ---- jalr_rd_x0: jalr x0 (plain jump through a register)
    task t_jalr_rd_x0;
        begin
            begin_case("jalr_rd_x0");
            imem_w(0, 32'h01400293); //    0: addi x5, x0, 20
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00028067); //    3: jalr x0, 0(x5)
            imem_w(4, 32'h00100a13); //    4: addi x20, x0, 1
            imem_w(5, 32'h5a500f93); //    5: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(5, 32'h00000014);
            exp_set(31, 32'h000005a5);
            run_case(5, 0, 1, 1);
        end
    endtask

    // ---- jalr_alu_dist1: addi x5 immediately before jalr: 1 stall + flush; stale x5 points to BAD (x21 would be set)
    task t_jalr_alu_dist1;
        begin
            begin_case("jalr_alu_dist1");
            imem_w(0, 32'h00c00293); //    0: addi x5, x0, 12
            imem_w(1, 32'h00028067); //    1: jalr x0, 0(x5)
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            imem_w(16, 32'h00100a93); //   16: addi x21, x0, 1
            imem_w(17, 32'hfc9ff06f); //   17: jal x0, -56 -> idx 3
            set_reg(5, 32'h00000040);
            set_reg(10, DBASE);
            exp_init;
            exp_set(5, 32'h0000000c);
            exp_set(31, 32'h000005a5);
            run_case(3, 1, 1, 1);
        end
    endtask

    // ---- jalr_alu_dist2: one gap before jalr: 0 stalls + flush
    task t_jalr_alu_dist2;
        begin
            begin_case("jalr_alu_dist2");
            imem_w(0, 32'h01000293); //    0: addi x5, x0, 16
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00028067); //    2: jalr x0, 0(x5)
            imem_w(3, 32'h00100a13); //    3: addi x20, x0, 1
            imem_w(4, 32'h5a500f93); //    4: addi x31, x0, 1445
            imem_w(16, 32'h00100a93); //   16: addi x21, x0, 1
            imem_w(17, 32'hfcdff06f); //   17: jal x0, -52 -> idx 4
            set_reg(5, 32'h00000040);
            set_reg(10, DBASE);
            exp_init;
            exp_set(5, 32'h00000010);
            exp_set(31, 32'h000005a5);
            run_case(4, 0, 1, 1);
        end
    endtask

    // ---- jalr_load_dist1: LW then jalr on the loaded target: 2 stalls + flush
    task t_jalr_load_dist1;
        begin
            begin_case("jalr_load_dist1");
            imem_w(0, 32'h02000093); //    0: addi x1, x0, 32
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00152023); //    3: sw x1, 0(x10)
            imem_w(4, 32'h00000013); //    4: addi x0, x0, 0
            imem_w(5, 32'h00052283); //    5: lw x5, 0(x10)
            imem_w(6, 32'h00028067); //    6: jalr x0, 0(x5)
            imem_w(7, 32'h00100a13); //    7: addi x20, x0, 1
            imem_w(8, 32'h5a500f93); //    8: addi x31, x0, 1445
            imem_w(32, 32'h00100a93); //   32: addi x21, x0, 1
            imem_w(33, 32'hf9dff06f); //   33: jal x0, -100 -> idx 8
            set_reg(5, 32'h00000080);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000020);
            exp_set(5, 32'h00000020);
            exp_set(31, 32'h000005a5);
            run_case(8, 2, 1, 1);
        end
    endtask

    // ---- jalr_load_dist2: LW, one NOP, jalr: 1 stall + flush
    task t_jalr_load_dist2;
        begin
            begin_case("jalr_load_dist2");
            imem_w(0, 32'h02400093); //    0: addi x1, x0, 36
            imem_w(1, 32'h00000013); //    1: addi x0, x0, 0
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00152023); //    3: sw x1, 0(x10)
            imem_w(4, 32'h00000013); //    4: addi x0, x0, 0
            imem_w(5, 32'h00052283); //    5: lw x5, 0(x10)
            imem_w(6, 32'h00000013); //    6: addi x0, x0, 0
            imem_w(7, 32'h00028067); //    7: jalr x0, 0(x5)
            imem_w(8, 32'h00100a13); //    8: addi x20, x0, 1
            imem_w(9, 32'h5a500f93); //    9: addi x31, x0, 1445
            imem_w(32, 32'h00100a93); //   32: addi x21, x0, 1
            imem_w(33, 32'hfa1ff06f); //   33: jal x0, -96 -> idx 9
            set_reg(5, 32'h00000080);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000024);
            exp_set(5, 32'h00000024);
            exp_set(31, 32'h000005a5);
            run_case(9, 1, 1, 1);
        end
    endtask

    // ---- wrongpath_jalr_squashed: a JALR fetched in the shadow of a taken branch must not redirect
    task t_wrongpath_jalr_squashed;
        begin
            begin_case("wrongpath_jalr_squashed");
            imem_w(0, 32'h00000663); //    0: beq x0, x0, +12 -> idx 3
            imem_w(1, 32'h00038067); //    1: jalr x0, 0(x7)
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            imem_w(16, 32'h00100a93); //   16: addi x21, x0, 1
            imem_w(17, 32'hfc9ff06f); //   17: jal x0, -56 -> idx 3
            set_reg(7, 32'h00000040);
            set_reg(10, DBASE);
            exp_init;
            exp_set(31, 32'h000005a5);
            run_case(2, 0, 1, 1);
        end
    endtask

    // ---- wrongpath_jal_squashed: a JAL in the shadow of a taken branch must not redirect or write its link
    task t_wrongpath_jal_squashed;
        begin
            begin_case("wrongpath_jal_squashed");
            imem_w(0, 32'h00000663); //    0: beq x0, x0, +12 -> idx 3
            imem_w(1, 32'h03c002ef); //    1: jal x5, +60 -> idx 16
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            imem_w(16, 32'h00100a93); //   16: addi x21, x0, 1
            imem_w(17, 32'hfc9ff06f); //   17: jal x0, -56 -> idx 3
            set_reg(10, DBASE);
            exp_init;
            exp_set(31, 32'h000005a5);
            run_case(2, 0, 1, 1);
        end
    endtask

    // ---- wrongpath_branch_squashed: a taken branch in the shadow of a taken branch must not redirect
    task t_wrongpath_branch_squashed;
        begin
            begin_case("wrongpath_branch_squashed");
            imem_w(0, 32'h00000663); //    0: beq x0, x0, +12 -> idx 3
            imem_w(1, 32'h02000e63); //    1: beq x0, x0, +60 -> idx 16
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            imem_w(16, 32'h00100a93); //   16: addi x21, x0, 1
            imem_w(17, 32'hfc9ff06f); //   17: jal x0, -56 -> idx 3
            set_reg(10, DBASE);
            exp_init;
            exp_set(31, 32'h000005a5);
            run_case(2, 0, 1, 1);
        end
    endtask

    // ---- wrongpath_load_squashed: a load in the shadow of a taken branch must not write its destination
    task t_wrongpath_load_squashed;
        begin
            begin_case("wrongpath_load_squashed");
            imem_w(0, 32'h00000663); //    0: beq x0, x0, +12 -> idx 3
            imem_w(1, 32'h00052303); //    1: lw x6, 0(x10)
            imem_w(2, 32'h00100a13); //    2: addi x20, x0, 1
            imem_w(3, 32'h5a500f93); //    3: addi x31, x0, 1445
            set_reg(6, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(31, 32'h000005a5);
            run_case(2, 0, 1, 1);
        end
    endtask

    // ---- taken_branches_back_to_back: three taken branches in a row (3 flushes)
    task t_taken_branches_back_to_back;
        begin
            begin_case("taken_branches_back_to_back");
            imem_w(0, 32'h00000463); //    0: beq x0, x0, +8 -> idx 2
            imem_w(1, 32'h00100a13); //    1: addi x20, x0, 1
            imem_w(2, 32'h00000463); //    2: beq x0, x0, +8 -> idx 4
            imem_w(3, 32'h00100a93); //    3: addi x21, x0, 1
            imem_w(4, 32'h00000463); //    4: beq x0, x0, +8 -> idx 6
            imem_w(5, 32'h00100b13); //    5: addi x22, x0, 1
            imem_w(6, 32'h5a500f93); //    6: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(31, 32'h000005a5);
            run_case(4, 0, 3, 1);
        end
    endtask

    // ---- stall_then_taken_branch: branch fetched while the previous instruction is stalled, then taken
    task t_stall_then_taken_branch;
        begin
            begin_case("stall_then_taken_branch");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00118213); //    7: addi x4, x3, 1
            imem_w(8, 32'h00000463); //    8: beq x0, x0, +8 -> idx 10
            imem_w(9, 32'h00100a13); //    9: addi x20, x0, 1
            imem_w(10, 32'h5a500f93); //   10: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000002b);
            exp_set(31, 32'h000005a5);
            run_case(10, 1, 1, 1);
        end
    endtask

    // ---- stall_then_jal: JAL fetched while the previous instruction is stalled
    task t_stall_then_jal;
        begin
            begin_case("stall_then_jal");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00118213); //    7: addi x4, x3, 1
            imem_w(8, 32'h008002ef); //    8: jal x5, +8 -> idx 10
            imem_w(9, 32'h00100a13); //    9: addi x20, x0, 1
            imem_w(10, 32'h5a500f93); //   10: addi x31, x0, 1445
            set_reg(3, 32'h00000066);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000002b);
            exp_set(5, 32'h00000024);
            exp_set(31, 32'h000005a5);
            run_case(10, 1, 1, 1);
        end
    endtask

    // ---- load_branch_chain: two load->branch pairs in a row, both with stalls, both taken
    task t_load_branch_chain;
        begin
            begin_case("load_branch_chain");
            imem_w(0, 32'h02a00093); //    0: addi x1, x0, 42
            imem_w(1, 32'h01c00113); //    1: addi x2, x0, 28
            imem_w(2, 32'h00000013); //    2: addi x0, x0, 0
            imem_w(3, 32'h00000013); //    3: addi x0, x0, 0
            imem_w(4, 32'h00152023); //    4: sw x1, 0(x10)
            imem_w(5, 32'h00252223); //    5: sw x2, 4(x10)
            imem_w(6, 32'h00052183); //    6: lw x3, 0(x10)
            imem_w(7, 32'h00019463); //    7: bne x3, x0, +8 -> idx 9
            imem_w(8, 32'h00100a13); //    8: addi x20, x0, 1
            imem_w(9, 32'h00452203); //    9: lw x4, 4(x10)
            imem_w(10, 32'h00021463); //   10: bne x4, x0, +8 -> idx 12
            imem_w(11, 32'h00100a93); //   11: addi x21, x0, 1
            imem_w(12, 32'h5a500f93); //   12: addi x31, x0, 1445
            set_reg(3, 32'h00000000);
            set_reg(4, 32'h00000000);
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h0000002a);
            exp_set(2, 32'h0000001c);
            exp_set(3, 32'h0000002a);
            exp_set(4, 32'h0000001c);
            exp_set(31, 32'h000005a5);
            run_case(11, 4, 2, 1);
        end
    endtask

    // ---- loop_countdown: 3-iteration loop: addi/bne dependency (stall) + taken-branch flush every iteration
    task t_loop_countdown;
        begin
            begin_case("loop_countdown");
            imem_w(0, 32'h00300093); //    0: addi x1, x0, 3
            imem_w(1, 32'h00110113); //    1: addi x2, x2, 1
            imem_w(2, 32'hfff08093); //    2: addi x1, x1, -1
            imem_w(3, 32'hfe009ce3); //    3: bne x1, x0, -8 -> idx 1
            imem_w(4, 32'h5a500f93); //    4: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(2, 32'h00000003);
            exp_set(31, 32'h000005a5);
            run_case(11, 3, 2, 1);
        end
    endtask

    // ---- loop_sum_1_to_10: sum 1..10 = 55
    task t_loop_sum_1_to_10;
        begin
            begin_case("loop_sum_1_to_10");
            imem_w(0, 32'h00a00093); //    0: addi x1, x0, 10
            imem_w(1, 32'h00110133); //    1: add x2, x2, x1
            imem_w(2, 32'hfff08093); //    2: addi x1, x1, -1
            imem_w(3, 32'hfe009ce3); //    3: bne x1, x0, -8 -> idx 1
            imem_w(4, 32'h5a500f93); //    4: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(2, 32'h00000037);
            exp_set(31, 32'h000005a5);
            run_case(32, 10, 9, 1);
        end
    endtask

    // ---- fibonacci_10: fib(10) = 55 with register shuffling and a loop-carried dependency
    task t_fibonacci_10;
        begin
            begin_case("fibonacci_10");
            imem_w(0, 32'h00000093); //    0: addi x1, x0, 0
            imem_w(1, 32'h00100113); //    1: addi x2, x0, 1
            imem_w(2, 32'h00a00193); //    2: addi x3, x0, 10
            imem_w(3, 32'h00208233); //    3: add x4, x1, x2
            imem_w(4, 32'h00010093); //    4: addi x1, x2, 0
            imem_w(5, 32'h00020113); //    5: addi x2, x4, 0
            imem_w(6, 32'hfff18193); //    6: addi x3, x3, -1
            imem_w(7, 32'hfe0198e3); //    7: bne x3, x0, -16 -> idx 3
            imem_w(8, 32'h5a500f93); //    8: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(1, 32'h00000037);
            exp_set(2, 32'h00000059);
            exp_set(4, 32'h00000059);
            exp_set(31, 32'h000005a5);
            run_case(54, 10, 9, 1);
        end
    endtask

    // ---- array_sum_loop: sum of a 4-word array: load-use stall + pointer-increment/bne stall every iteration
    task t_array_sum_loop;
        begin
            begin_case("array_sum_loop");
            imem_w(0, 32'h00300593); //    0: addi x11, x0, 3
            imem_w(1, 32'h00500613); //    1: addi x12, x0, 5
            imem_w(2, 32'h00700693); //    2: addi x13, x0, 7
            imem_w(3, 32'h00b00713); //    3: addi x14, x0, 11
            imem_w(4, 32'h00000013); //    4: addi x0, x0, 0
            imem_w(5, 32'h00000013); //    5: addi x0, x0, 0
            imem_w(6, 32'h00b52023); //    6: sw x11, 0(x10)
            imem_w(7, 32'h00c52223); //    7: sw x12, 4(x10)
            imem_w(8, 32'h00d52423); //    8: sw x13, 8(x10)
            imem_w(9, 32'h00e52623); //    9: sw x14, 12(x10)
            imem_w(10, 32'h00050313); //   10: addi x6, x10, 0
            imem_w(11, 32'h01050393); //   11: addi x7, x10, 16
            imem_w(12, 32'h00032403); //   12: lw x8, 0(x6)
            imem_w(13, 32'h00810133); //   13: add x2, x2, x8
            imem_w(14, 32'h00430313); //   14: addi x6, x6, 4
            imem_w(15, 32'hfe731ae3); //   15: bne x6, x7, -12 -> idx 12
            imem_w(16, 32'h5a500f93); //   16: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(2, 32'h0000001a);
            exp_set(6, DBASE + 32'h00000010);
            exp_set(7, DBASE + 32'h00000010);
            exp_set(8, 32'h0000000b);
            exp_set(11, 32'h00000003);
            exp_set(12, 32'h00000005);
            exp_set(13, 32'h00000007);
            exp_set(14, 32'h0000000b);
            exp_set(31, 32'h000005a5);
            run_case(29, 8, 3, 1);
        end
    endtask

    // ---- bubble_sort_6: bubble sort of 6 signed words in data memory (loads, stores, load->branch, nested loops)
    task t_bubble_sort_6;
        begin
            begin_case("bubble_sort_6");
            imem_w(0, 32'h00500593); //    0: addi x11, x0, 5
            imem_w(1, 32'hffe00613); //    1: addi x12, x0, -2
            imem_w(2, 32'h00900693); //    2: addi x13, x0, 9
            imem_w(3, 32'h00100713); //    3: addi x14, x0, 1
            imem_w(4, 32'hff900793); //    4: addi x15, x0, -7
            imem_w(5, 32'h00300813); //    5: addi x16, x0, 3
            imem_w(6, 32'h00000013); //    6: addi x0, x0, 0
            imem_w(7, 32'h00000013); //    7: addi x0, x0, 0
            imem_w(8, 32'h00b52023); //    8: sw x11, 0(x10)
            imem_w(9, 32'h00c52223); //    9: sw x12, 4(x10)
            imem_w(10, 32'h00d52423); //   10: sw x13, 8(x10)
            imem_w(11, 32'h00e52623); //   11: sw x14, 12(x10)
            imem_w(12, 32'h00f52823); //   12: sw x15, 16(x10)
            imem_w(13, 32'h01052a23); //   13: sw x16, 20(x10)
            imem_w(14, 32'h00500093); //   14: addi x1, x0, 5
            imem_w(15, 32'h00000113); //   15: addi x2, x0, 0
            imem_w(16, 32'h00050193); //   16: addi x3, x10, 0
            imem_w(17, 32'h0001a203); //   17: lw x4, 0(x3)
            imem_w(18, 32'h0041a283); //   18: lw x5, 4(x3)
            imem_w(19, 32'h0042d663); //   19: bge x5, x4, +12 -> idx 22
            imem_w(20, 32'h0051a023); //   20: sw x5, 0(x3)
            imem_w(21, 32'h0041a223); //   21: sw x4, 4(x3)
            imem_w(22, 32'h00418193); //   22: addi x3, x3, 4
            imem_w(23, 32'h00110113); //   23: addi x2, x2, 1
            imem_w(24, 32'hfe1142e3); //   24: blt x2, x1, -28 -> idx 17
            imem_w(25, 32'hfff08093); //   25: addi x1, x1, -1
            imem_w(26, 32'hfc009ae3); //   26: bne x1, x0, -44 -> idx 15
            imem_w(27, 32'h00052583); //   27: lw x11, 0(x10)
            imem_w(28, 32'h00452603); //   28: lw x12, 4(x10)
            imem_w(29, 32'h00852683); //   29: lw x13, 8(x10)
            imem_w(30, 32'h00c52703); //   30: lw x14, 12(x10)
            imem_w(31, 32'h01052783); //   31: lw x15, 16(x10)
            imem_w(32, 32'h01452803); //   32: lw x16, 20(x10)
            imem_w(33, 32'h5a500f93); //   33: addi x31, x0, 1445
            set_reg(10, DBASE);
            exp_init;
            exp_set(2, 32'h00000001);
            exp_set(3, DBASE + 32'h00000004);
            exp_set(4, 32'hfffffff9);
            exp_set(5, 32'hfffffffe);
            exp_set(11, 32'hfffffff9);
            exp_set(12, 32'hfffffffe);
            exp_set(13, 32'h00000001);
            exp_set(14, 32'h00000003);
            exp_set(15, 32'h00000005);
            exp_set(16, 32'h00000009);
            exp_set(31, 32'h000005a5);
            run_case(150, 50, 20, 0);
        end
    endtask

    // =============================================================================
    //                                   MAIN
    // =============================================================================
    initial begin
        clk = 1'b0; reset = 1'b1; counting = 1'b0; L0 = 0;
        n_tests = 0; n_func_fail = 0; n_timing_mis = 0; n_sig_mis = 0;
        stall_cnt = 0; flush_cnt = 0; current_case = "init";
`ifdef DUMP
        $dumpfile("riscv_pipeline_tb.vcd");
        $dumpvars(0, riscv_pipeline_tb);
`endif
        #1;
        $display("\n===== 0. calibration =====");
        t_cal_baseline;
        $display("\n===== 1. forwarding =====");
        t_fwd_rs1_dist1;
        t_fwd_rs2_dist1;
        t_fwd_rs1_dist2;
        t_fwd_dist3_regfile;
        t_fwd_both_operands;
        t_fwd_same_producer_both;
        t_fwd_newest_writer_wins;
        t_fwd_three_writers;
        t_fwd_chain;
        t_fwd_self_increment;
        t_fwd_x0_never_forwarded;
        t_fwd_shift_amount;
        t_fwd_lui_addi_constant;
        $display("\n===== 2. alu =====");
        t_alu_rtype_all;
        t_alu_itype_all;
        t_alu_upper_immediates;
        t_auipc_after_taken_jump;
        $display("\n===== 3. memory =====");
        t_mem_sw_lw_adjacent;
        t_mem_offsets_signed;
        t_mem_subword_loads;
        t_mem_subword_stores;
        t_mem_wrong_path_store_squashed;
        $display("\n===== 4. load-use =====");
        t_lu_rs1_dist1;
        t_lu_rs2_dist1;
        t_lu_both_operands;
        t_lu_dist2_nop;
        t_lu_dist2_independent_instr;
        t_lu_dist3;
        t_lu_two_loads_then_use;
        t_lu_chain;
        t_lu_same_dest_newest_wins;
        t_lu_store_data;
        t_lu_store_address;
        t_lu_pointer_chase;
        t_lu_x0_destination;
        $display("\n===== 5. branch hazards =====");
        t_alu_beq_rs2_dist1;
        t_alu_beq_rs1_dist1;
        t_alu_bne_dist1_not_taken;
        t_alu_blt_dist1_signed;
        t_alu_bltu_dist1_unsigned;
        t_alu_bge_dist1;
        t_alu_bgeu_dist1;
        t_alu_branch_both_operands;
        t_alu_branch_dist2;
        t_alu_branch_dist3;
        t_load_branch_dist1_taken;
        t_load_branch_dist1_not_taken;
        t_load_branch_dist2;
        t_load_branch_dist3;
        $display("\n===== 6. branch conditions =====");
        t_branch_condition_matrix;
        t_branch_far_forward_backward;
        $display("\n===== 7. jal / jalr =====");
        t_jal_link_and_flush;
        t_jal_rd_x0;
        t_jal_chain;
        t_jal_far_forward_backward;
        t_jalr_basic_link;
        t_jalr_lsb_cleared;
        t_jalr_imm_offsets;
        t_jalr_rd_equals_rs1;
        t_jalr_rd_x0;
        t_jalr_alu_dist1;
        t_jalr_alu_dist2;
        t_jalr_load_dist1;
        t_jalr_load_dist2;
        $display("\n===== 8. flush & stall interaction =====");
        t_wrongpath_jalr_squashed;
        t_wrongpath_jal_squashed;
        t_wrongpath_branch_squashed;
        t_wrongpath_load_squashed;
        t_taken_branches_back_to_back;
        t_stall_then_taken_branch;
        t_stall_then_jal;
        t_load_branch_chain;
        $display("\n===== 9. programs =====");
        t_loop_countdown;
        t_loop_sum_1_to_10;
        t_fibonacci_10;
        t_array_sum_loop;
        t_bubble_sort_6;

        $display("\n==================== SUMMARY ====================");
        $display("tests run                      : %0d", n_tests);
        $display("functional failures            : %0d", n_func_fail);
        $display("timing (stall/flush) mismatches: %0d", n_timing_mis);
`ifdef STALL_SIG
        $display("stall/flush signal mismatches  : %0d", n_sig_mis);
`endif
        if (n_func_fail == 0) $display("FUNCTIONAL: PASS");
        else                  $display("FUNCTIONAL: FAIL");
        if (n_timing_mis == 0) $display("TIMING    : PASS (all asserted stall/flush counts match the hazard table)");
        else                   $display("TIMING    : %0d test(s) differ from the hazard table -- see [TIMING] lines", n_timing_mis);
        $finish;
    end

endmodule