`timescale 1ns / 1ps

module tb_ALU_module;

    // Inputs to the ALU
    reg [31:0] rs1;
    reg [31:0] rs2_imm2;
    reg isALUreg;
    reg isALUimm;
    reg [7:0] alu_op_onehot;

    // Outputs from the ALU
    wire [31:0] result;
    wire zero;

    // Instantiate the ALU
    ALU uut (
        .rs1(rs1),
        .rs2_imm2(rs2_imm2),
        .alu_function3_selector(alu_op_onehot),
        .result(result),
        .zero_case(zero)
    );

    // Define the ALU operation codes (copy from your ALU)
    localparam ALU_ADD        = 8'b00000001;  // bit 0
    localparam ALU_SUB        = 8'b00000010;  // bit 1
    localparam ALU_AND        = 8'b00000100;  // bit 2
    localparam ALU_OR         = 8'b00001000;  // bit 3
    localparam ALU_XOR        = 8'b00010000;  // bit 4
    localparam ALU_SLT        = 8'b00100000;  // bit 5
    localparam ALU_SLL        = 8'b01000000;  // bit 6
    localparam ALU_SRL        = 8'b10000000;  // bit 7

    initial begin
        $dumpfile("output\\waveform.vcd");    // Tells the simulator to write waveform data to this file
        $dumpvars(0, tb_ALU_module);          // Dumps all variables from testbench module

        // Initialize inputs
        rs1 = 0;
        rs2_imm2 = 0;
        alu_op_onehot = 8'b0;

        // Wait for 10 ns
        #10;

        // Test ADD (R-type)
        rs1 = 32'd15;
        rs2_imm2 = 32'd27;
        alu_op_onehot = ALU_ADD;
        #10;
        $display("ADD: %d + %d = %d", rs1, rs2_imm2, result);

        // Test SUB (R-type)
        alu_op_onehot = ALU_SUB;
        #10;
        $display("SUB: %d - %d = %d", rs1, rs2_imm2, result);

        // Test AND (I-type)
        rs2_imm2 = 32'hF0F0F0F0;
        alu_op_onehot = ALU_AND;
        #10;
        $display("AND: %h & %h = %h", rs1, rs2_imm2, result);

        // Test OR (I-type)
        alu_op_onehot = ALU_OR;
        #10;
        $display("OR: %h | %h = %h", rs1, rs2_imm2, result);

        // Test XOR (I-type)
        alu_op_onehot = ALU_XOR;
        #10;
        $display("XOR: %h ^ %h = %h", rs1, rs2_imm2, result);

        // Test SLT (R-type), rs1 < rs2
        rs1 = 32'd10;
        rs2_imm2 = 32'd20;
        alu_op_onehot = ALU_SLT;
        #10;
        $display("SLT: %d < %d = %d", rs1, rs2_imm2, result);

        // Test SLT (R-type), rs1 > rs2
        rs1 = 32'd25;
        rs2_imm2 = 32'd20;
        #10;
        $display("SLT: %d < %d = %d", rs1, rs2_imm2, result);

        // Test SLL (shift left logical) (I-type), shift by 3
        rs1 = 32'h00000001;
        rs2_imm2 = 32'd3; // shift amount = 3
        alu_op_onehot = ALU_SLL;
        #10;
        $display("SLL: %h << %d = %h", rs1, rs2_imm2[4:0], result);

        // Test SRL (shift right logical) (I-type), shift by 2
        rs2_imm2 = 32'd2;
        alu_op_onehot = ALU_SRL;
        #10;
        $display("SRL: %h >> %d = %h", rs1, rs2_imm2[4:0], result);

        $display("All tests completed.");
        $stop;
    end

endmodule
