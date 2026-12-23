`include "instr_defs.vh"

module riscv_pipeline (
    input clk,
    input reset
);

    // IF STAGE

    wire [31:0] if_instruction;
    wire [31:0] if_pc;
    wire [31:0] if_pc_plus_4;

    wire if_enable = !stall_if;
    reg [31:0] redirect_addr;
    reg redirect_enable;

    if_stage if_stage_unit (
        .clk(clk),
        .reset(reset),
        .enable(if_enable),

        .redirect_addr(redirect_addr),
        .redirect_enable(redirect_enable),

        .instruction(if_instruction),
        .pc(if_pc),
        .pc_plus_4(if_pc_plus_4)
    );


    // IF/ID PIPELINE REGISTER

    wire [31:0] id_instruction;
    wire [31:0] id_pc;
    wire [31:0] id_pc_plus_4;

    wire if_id_enable = !stall_id;
    wire if_id_flush = redirect_enable && if_enable;

    if_id_reg if_id_reg_unit (
        .clk(clk),
        .reset(reset),
        .enable(if_id_enable),
        .flush(if_id_flush),

        .pc_in(if_pc),
        .pc_plus_4_in(if_pc_plus_4),
        .instruction_in(if_instruction),

        .pc_out(id_pc),
        .pc_plus_4_out(id_pc_plus_4),
        .instruction_out(id_instruction)
    );

    // ID STAGE

    reg [31:0] id_forwarded_rs1;
    reg [31:0] id_forwarded_rs2;


    wire [4:0] id_rd, id_rs1, id_rs2;
    wire id_rs1_used, id_rs2_used;

    wire [31:0] id_immediate;
    wire [5:0] id_inst_id;
    wire [2:0] id_inst_type;

    wire [1:0] id_mem_size;
    wire id_mem_unsigned;
    wire id_mem_read, id_mem_write;
    wire id_reg_write;

    wire id_alu_a_sel, id_alu_b_sel;
    wire [1:0] id_write_back_sel;
    wire [1:0] id_pc_sel;
    wire [2:0] id_branch_cntrl;
    wire [3:0] id_alu_cntrl;

    id_stage id_stage_unit (
        .instruction(id_instruction),

        .rd(id_rd),
        .rs1(id_rs1),
        .rs2(id_rs2),

        .rs1_used(id_rs1_used),
        .rs2_used(id_rs2_used),

        .immediate(id_immediate),
        .inst_id(id_inst_id),
        .inst_type(id_inst_type),

        .mem_size(id_mem_size),
        .mem_unsigned(id_mem_unsigned),
        .mem_read(id_mem_read),
        .mem_write(id_mem_write),
        .reg_write(id_reg_write),

        .alu_a_sel(id_alu_a_sel),
        .alu_b_sel(id_alu_b_sel),
        .write_back_sel(id_write_back_sel),
        .pc_sel(id_pc_sel),
        .branch_cntrl(id_branch_cntrl),
        .alu_cntrl(id_alu_cntrl)
    );


    wire [31:0] rf_read_data1;
    wire [31:0] rf_read_data2;

    regfile regfile_unit (
        .clk(clk),

        .rs1(id_rs1),
        .rs2(id_rs2),

        .rd(wb_rd_out),
        .write_data(writeback_data),
        .write_en(wb_reg_write_out),

        .read_data1(rf_read_data1),
        .read_data2(rf_read_data2)
    );

    wire [31:0] ex_pc, ex_pc_plus_4;
    wire [4:0] ex_rd, ex_rs1, ex_rs2;
    wire ex_rs1_used, ex_rs2_used;

    wire [31:0] ex_rs1_data, ex_rs2_data, ex_immediate;

    wire [1:0] ex_mem_size, ex_write_back_sel;
    wire ex_mem_unsigned, ex_mem_read, ex_mem_write;
    wire ex_reg_write;

    wire ex_alu_a_sel, ex_alu_b_sel;
    wire [3:0] ex_alu_cntrl;

    wire branch_taken;

    branch_compare branch_compare_unit (
        .reg_data1(id_forwarded_rs1),
        .reg_data2(id_forwarded_rs2),
        .comp_type(id_branch_cntrl),
        .branch_taken(branch_taken)
    );

    always @(*) begin
        redirect_enable = 1'b0;
        redirect_addr   = id_pc + id_immediate;

        case (id_pc_sel)
            2'b01: begin
                redirect_enable = branch_taken;
                redirect_addr   = id_pc + id_immediate;
            end

            2'b10: begin
                redirect_enable = 1'b1;
                redirect_addr =
                    (id_forwarded_rs1 + id_immediate) & 32'hFFFFFFFE;
            end

            2'b11: begin
                redirect_enable = 1'b1;
                redirect_addr   = id_pc + id_immediate;
            end

            default: begin
                redirect_enable = 1'b0;
                redirect_addr   = id_pc_plus_4;
            end
        endcase
    end

    wire [31:0] id_ex_rs1_data =
        (wb_reg_write_out && wb_rd_out != 0 && wb_rd_out == id_rs1)
        ? writeback_data : rf_read_data1;

    wire [31:0] id_ex_rs2_data =
        (wb_reg_write_out && wb_rd_out != 0 && wb_rd_out == id_rs2)
        ? writeback_data : rf_read_data2;

    id_ex_reg id_ex_reg_unit (
        .clk(clk),
        .reset(reset),
        .enable(1'b1),
        .flush(flush_ex),

        .pc_in(id_pc),
        .pc_plus_4_in(id_pc_plus_4),

        .rd_in(id_rd),
        .rs1_in(id_rs1),
        .rs2_in(id_rs2),

        .rs1_data_in(id_ex_rs1_data),
        .rs2_data_in(id_ex_rs2_data),

        .rs1_used_in(id_rs1_used),
        .rs2_used_in(id_rs2_used),

        .immediate_in(id_immediate),

        .mem_size_in(id_mem_size),
        .mem_unsigned_in(id_mem_unsigned),
        .mem_read_in(id_mem_read),
        .mem_write_in(id_mem_write),

        .reg_write_in(id_reg_write),

        .alu_a_sel_in(id_alu_a_sel),
        .alu_b_sel_in(id_alu_b_sel),
        .alu_cntrl_in(id_alu_cntrl),

        .write_back_sel_in(id_write_back_sel),

        .pc_out(ex_pc),
        .pc_plus_4_out(ex_pc_plus_4),

        .rd_out(ex_rd),
        .rs1_out(ex_rs1),
        .rs2_out(ex_rs2),

        .rs1_data_out(ex_rs1_data),
        .rs2_data_out(ex_rs2_data),

        .rs1_used_out(ex_rs1_used),
        .rs2_used_out(ex_rs2_used),

        .immediate_out(ex_immediate),

        .mem_size_out(ex_mem_size),
        .mem_unsigned_out(ex_mem_unsigned),
        .mem_read_out(ex_mem_read),
        .mem_write_out(ex_mem_write),

        .reg_write_out(ex_reg_write),

        .alu_a_sel_out(ex_alu_a_sel),
        .alu_b_sel_out(ex_alu_b_sel),
        .alu_cntrl_out(ex_alu_cntrl),

        .write_back_sel_out(ex_write_back_sel)
    );

    wire [31:0] ex_alu_result;
    wire [31:0] ex_forwarded_rs2;

    ex_stage ex_stage_unit (
        .rs1_data(ex_rs1_data),
        .rs2_data(ex_rs2_data),
        .immediate(ex_immediate),
        .pc(ex_pc),

        .alu_a_sel(ex_alu_a_sel),
        .alu_b_sel(ex_alu_b_sel),
        .alu_cntrl(ex_alu_cntrl),

        .ex_mem_alu_result(mem_alu_result),
        .mem_wb_writeback_data(writeback_data),
        .forward_ex_a(forward_ex_a),
        .forward_ex_b(forward_ex_b),

        .alu_result(ex_alu_result),
        .rs2_forwarded_ex(ex_forwarded_rs2)
    );


    wire [31:0] mem_pc_plus_4;
    wire [31:0] mem_alu_result;
    wire [31:0] mem_rs2_data;
    wire [31:0] mem_immediate;

    wire [4:0] mem_rd;

    wire [1:0] mem_mem_size, mem_write_back_sel;
    wire mem_mem_unsigned, mem_mem_read, mem_mem_write;
    wire mem_reg_write;

    wire [31:0] ex_result_final =
    (ex_write_back_sel == 2'b11) ? ex_immediate :    // LUI
    (ex_write_back_sel == 2'b10) ? ex_pc_plus_4 :    // JAL / JALR link
    ex_alu_result;        

    ex_mem_reg ex_mem_reg_unit (
        .clk(clk),
        .reset(reset),
        .enable(1'b1),

        .pc_plus_4_in(ex_pc_plus_4),
        .alu_result_in(ex_result_final),
        .rs2_data_in(ex_forwarded_rs2),
        .immediate_in(ex_immediate),
        .rd_in(ex_rd),

        .mem_size_in(ex_mem_size),
        .mem_unsigned_in(ex_mem_unsigned),
        .mem_read_in(ex_mem_read),
        .mem_write_in(ex_mem_write),

        .reg_write_in(ex_reg_write),
        .write_back_sel_in(ex_write_back_sel),

        .pc_plus_4_out(mem_pc_plus_4),
        .alu_result_out(mem_alu_result),
        .rs2_data_out(mem_rs2_data),
        .immediate_out(mem_immediate),
        .rd_out(mem_rd),

        .mem_size_out(mem_mem_size),
        .mem_unsigned_out(mem_mem_unsigned),
        .mem_read_out(mem_mem_read),
        .mem_write_out(mem_mem_write),

        .reg_write_out(mem_reg_write),
        .write_back_sel_out(mem_write_back_sel)
    );

    wire [31:0] wb_mem_read_data;
    wire [31:0] wb_alu_result;
    wire [31:0] wb_pc_plus_4;
    wire [31:0] wb_immediate;

    wire [4:0] wb_rd;

    wire wb_reg_write;
    wire [1:0] wb_write_back_sel;


    mem_stage mem_stage_unit (
        .clk(clk),
        .alu_result(mem_alu_result),
        .rs2_data(mem_rs2_data),
        .pc_plus_4(mem_pc_plus_4),
        .immediate(mem_immediate),
        .rd(mem_rd),

        .mem_size(mem_mem_size),
        .mem_unsigned(mem_mem_unsigned),
        .mem_read(mem_mem_read),
        .mem_write(mem_mem_write),

        .reg_write(mem_reg_write),
        .write_back_sel(mem_write_back_sel),

        .mem_read_data(wb_mem_read_data),
        .alu_result_out(wb_alu_result),
        .pc_plus_4_out(wb_pc_plus_4),
        .immediate_out(wb_immediate),
        .rd_out(wb_rd),
        .reg_write_out(wb_reg_write),
        .write_back_sel_out(wb_write_back_sel)
    );


    wire [31:0] wb_mem_data, wb_alu_data;
    wire [31:0] wb_pc_data, wb_imm_data;
    wire [4:0] wb_rd_out;
    wire wb_reg_write_out;
    wire [1:0] wb_sel_out;


    mem_wb_reg mem_wb_reg_unit (
        .clk(clk),
        .reset(reset),
        .enable(1'b1),

        .mem_read_data_in(wb_mem_read_data),
        .alu_result_in(wb_alu_result),
        .pc_plus_4_in(wb_pc_plus_4),
        .immediate_in(wb_immediate),
        .rd_in(wb_rd),
        .reg_write_in(wb_reg_write),
        .write_back_sel_in(wb_write_back_sel),

        .mem_read_data_out(wb_mem_data),
        .alu_result_out(wb_alu_data),
        .pc_plus_4_out(wb_pc_data),
        .immediate_out(wb_imm_data),
        .rd_out(wb_rd_out),
        .reg_write_out(wb_reg_write_out),
        .write_back_sel_out(wb_sel_out)
    );

    wire [31:0] writeback_data;

    wb_stage wb_stage_unit (
        .mem_read_data(wb_mem_data),
        .alu_result(wb_alu_data),
        .pc_plus_4(wb_pc_data),
        .immediate(wb_imm_data),
        .write_back_sel(wb_sel_out),
        .write_back(writeback_data)
    );

    wire [1:0] forward_ex_a, forward_ex_b;
    wire [1:0] forward_id_a, forward_id_b;

    forwarding_unit forwarding_unit_inst (
        .ex_rs1(ex_rs1),
        .ex_rs2(ex_rs2),

        .id_rs1(id_rs1),
        .id_rs2(id_rs2),

        .ex_mem_rd(mem_rd),
        .ex_mem_reg_write(mem_reg_write),
        .ex_mem_mem_read(mem_mem_read),

        .mem_wb_rd(wb_rd_out),
        .mem_wb_reg_write(wb_reg_write_out),

        .id_rs1_used(id_rs1_used),
        .id_rs2_used(id_rs2_used),

        .ex_rs1_used(ex_rs1_used),
        .ex_rs2_used(ex_rs2_used),

        .forward_ex_a(forward_ex_a),
        .forward_ex_b(forward_ex_b),

        .forward_id_a(forward_id_a),
        .forward_id_b(forward_id_b)
    );


    wire stall_if;
    wire stall_id;
    wire flush_ex;

    wire id_early_branch;

    assign id_early_branch =
        (id_inst_id >= `INST_BEQ &&
        id_inst_id <= `INST_BGEU) ||
        (id_inst_id == `INST_JALR);

    hazard_detection_unit hazard_detection_unit_inst (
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

    always @(*) begin
        case (forward_id_a)
            2'b00: id_forwarded_rs1 = rf_read_data1;
            2'b01: id_forwarded_rs1 = writeback_data;
            2'b10: id_forwarded_rs1 = mem_alu_result;
            default: id_forwarded_rs1 = rf_read_data1;
        endcase

        case (forward_id_b)
            2'b00: id_forwarded_rs2 = rf_read_data2;
            2'b01: id_forwarded_rs2 = writeback_data;
            2'b10: id_forwarded_rs2 = mem_alu_result;
            default: id_forwarded_rs2 = rf_read_data2;
        endcase
    end

endmodule