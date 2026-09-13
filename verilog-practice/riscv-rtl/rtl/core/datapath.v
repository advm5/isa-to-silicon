module datapath(
    input clk,
    input reset,
    output [31:0] alu_result
);

    wire [1:0] mem_size;
    wire mem_unsigned;

    wire mem_read, mem_write;
    wire write_en, alu_a_sel, alu_b_sel;
    wire [1:0] write_back_sel;
    wire [1:0] pc_sel;

    wire [2:0] branch_cntrl;

    wire [3:0] alu_cntrl;
    wire [31:0] alu_a, alu_b;
    reg [31:0] write_back;

    wire [31:0] mem_addr, mem_write_data, mem_read_data;

    wire [4:0] rs1, rs2, rd;
    wire [6:0] opcode, funct7;
    wire [2:0] funct3, inst_type;
    // wire [3:0] fm, pred, succ;
    wire [5:0] inst_id;
    wire [31:0] read_data1;
    wire [31:0] read_data2;

    wire [31:0] immediate;

    wire branch_taken;
    wire [31:0] instruction;
    reg [31:0] pc;
    wire [31:0] pc_plus_4, pc_plus_imm, pc_jalr;
    reg [31:0] next_pc;
    parameter REST_PC = 32'h00000000;

    instruction_memory instruction_memory_unit(
        .address(pc),
        .instruction(instruction)
    );

    instr_decoder decoder_unit(
        .instruction(instruction),

        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        // .fm(fm),
        // .pred(pred),
        // .succ(succ),
        .inst_type(inst_type),
        .inst_id(inst_id)
    );

    imm_gen imm_gen_unit(
        .instruction(instruction),
        .inst_type(inst_type),
        .immediate(immediate)
    );

    control_unit control_unit_unit(
        .inst_id(inst_id),
        .mem_size(mem_size),
        .mem_unsigned(mem_unsigned),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .write_en(write_en),
        .alu_a_sel(alu_a_sel),
        .alu_b_sel(alu_b_sel),
        .write_back_sel(write_back_sel),
        .pc_sel(pc_sel),
        .branch_cntrl(branch_cntrl),
        .alu_cntrl(alu_cntrl)
    );
    
    regfile regfile_unit(
        .clk(clk),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_back),
        .write_en(write_en),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    alu alu_unit(
        .a(alu_a),
        .b(alu_b),
        .alu_cntrl(alu_cntrl),
        .result(alu_result)
    );

    data_memory data_memory_unit(
        .clk(clk),
        .address(mem_addr),
        .mem_size(mem_size),
        .mem_unsigned(mem_unsigned),
        .write_data(mem_write_data),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .read_data(mem_read_data)
    );

    branch_compare branch_compare_unit(
        .reg_data1(read_data1),
        .reg_data2(read_data2),
        .comp_type(branch_cntrl),
        .branch_taken(branch_taken)
    );


    assign mem_addr = alu_result;
    assign mem_write_data = read_data2;

    assign alu_a = (alu_a_sel)? pc : read_data1;
    assign alu_b = (alu_b_sel)? immediate : read_data2;

    always@(*) begin
        case (write_back_sel)
            2'b00: write_back = alu_result;
            2'b01: write_back = mem_read_data;
            2'b10: write_back = pc_plus_4;
            2'b11: write_back = immediate;
            default: write_back = 32'b0;
        endcase
    end


    assign pc_plus_4 = pc + 32'd4;
    assign pc_plus_imm = pc + immediate;
    assign pc_jalr = alu_result & 32'hFFFFFFFE;

    always@(*) begin
        case (pc_sel)
            2'b00: next_pc = pc_plus_4;

            2'b01: next_pc = branch_taken ? pc_plus_imm : 
                            pc_plus_4;

            2'b10: next_pc = pc_jalr;

            2'b11: next_pc = pc_plus_imm;

            default: next_pc = pc_plus_4;
            
        endcase
    end
    always@(posedge clk) begin
        if (reset)
            pc <= REST_PC;
        else
            pc <= next_pc;
    end


endmodule