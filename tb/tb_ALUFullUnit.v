`timescale 1ns / 1ps

module tb_ALUFullUnit;

    // Inputs
    reg isALUimm;
    reg [31:0] rs1, rs2_or_imm2;
    reg [2:0] function_3_selector;
    reg [6:0] function_7_selector;

    // Outputs
    wire [31:0] result;
    wire zero;

    // Instantiate the ALUUnit
    ALUFullUnit uut (
        .isALUimm(isALUimm),
        .rs1(rs1),
        .rs2_or_imm2(rs2_or_imm2),
        .function_3_selector(function_3_selector),
        .function_7_selector(function_7_selector),
        .result(result),
        .zero(zero)
    );

    initial begin
        $dumpfile("output\\waveform.vcd");    // Tells the simulator to write waveform data to this file
        $dumpvars(0, tb_ALUFullUnit);          // Dumps all variables from testbench module


        $display("=== ALUUnit Testbench ===");

        // Test ADD (R-type): funct7 = 0, funct3 = 000
        isALUimm = 0;
        rs1 = 32'h00000005;
        rs2_or_imm2 = 32'h0000000A;
        function_3_selector = 3'b000;
        function_7_selector = 7'b0000000;
        #10;
        $display("ADD (R): %0d + %0d = %0d (zero=%b)", rs1, rs2_or_imm2, result, zero);

        // Test SUB (R-type): funct7 = 0100000, funct3 = 000
        function_7_selector = 7'b0100000;
        #10;
        $display("SUB (R): %0d - %0d = %0d (zero=%b)", rs1, rs2_or_imm2, result, zero);

        // Test AND (I-type): funct3 = 111, funct7 = X
        isALUimm = 1;
        rs1 = 32'hF0F0F0F0;
        rs2_or_imm2 = 32'h0F0F0F0F;
        function_3_selector = 3'b111;
        function_7_selector = 7'b0000000; // ignored
        #10;
        $display("ANDI (I): 0x%h & 0x%h = 0x%h", rs1, rs2_or_imm2, result);

        // Test SLL (R-type): funct3 = 001, funct7 = 0000000
        isALUimm = 0;
        rs1 = 32'h00000001;
        rs2_or_imm2 = 32'h00000004;
        function_3_selector = 3'b001;
        function_7_selector = 7'b0000000;
        #10;
        $display("SLL (R): 0x%h << 4 = 0x%h", rs1, result);

        // Test SLTU (R-type): funct3 = 011, funct7 = 0000000
        rs1 = 32'h00000001;
        rs2_or_imm2 = 32'hFFFFFFFF; // rs2 > rs1 unsigned
        function_3_selector = 3'b011;
        function_7_selector = 7'b0000000;
        #10;
        $display("SLTU (R): %0d < %0d = %0d", rs1, rs2_or_imm2, result);

        // Test XOR (I-type): funct3 = 100
        isALUimm = 1;
        rs1 = 32'hA5A5A5A5;
        rs2_or_imm2 = 32'h5A5A5A5A;
        function_3_selector = 3'b100;
        #10;
        $display("XORI (I): 0x%h ^ 0x%h = 0x%h", rs1, rs2_or_imm2, result);

        // Finish simulation
        $finish;
    end

endmodule
