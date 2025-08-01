`timescale 1ns/1ps

module tb_pc_modules;

  

  // Clock and Reset
  reg clk;
  reg reset;

  // Inputs to PCLogic
  reg [31:0] PC_in;
  reg [31:0] imm;
  reg isJAL, isJALR, isBranch, branchConditiontrue;
  reg [31:0] rs1;  // Add this


  // Wires between PCLogic and ProgramCounter
  wire [31:0] nextPC;
  wire [31:0] currentPC;

  // Instantiate PCLogic
  PCLogic uut_pc_logic (
    .pc_in(currentPC),
    .imm(imm),
    .rs1(rs1), 
    .isJAL(isJAL),
    .isJALR(isJALR),
    .isBranch(isBranch),
    .branchConditiontrue(branchConditiontrue),
    .pc_out(nextPC)
  );

  // Instantiate ProgramCounter
  ProgramCounter uut_pc (
    .clk(clk),
    .reset(reset),
    .PC_next(nextPC),
    .PC(currentPC)
  );

  // Clock generator
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // 10ns period
  end

  integer cycle_count = 0;

// Simulation control for 20 clock cycles
  always @(posedge clk) begin
      cycle_count <= cycle_count + 1;
      if (cycle_count == 20) begin
          $display("20 clock cycles completed. Stopping simulation.");
          $finish;
      end
  end

  // Test sequence
  initial begin
    //$display("Time\tReset\tPC\tNextPC\tisJAL\tisBranch\tisJALR\timm");
    $dumpfile("output\\waveform.vcd");    // Tells the simulator to write waveform data to this file
    $dumpvars(0, tb_pc_modules);      // Dumps all variables from testbench module

    // Initial values
    // And drive it in your initial block
    rs1 = 32'h00000000;
    reset = 1;
    imm = 0;
    isJAL = 0;
    isBranch = 0;
    branchConditiontrue = 0;
    isJALR = 0;

    #10 reset = 0;  // Deassert reset
    #10;
    
    // Normal instruction fetch (PC + 4)
    imm = 4;
    #10;
    //$display("%0dns\t%b\t%h\t%h\t%b\t%b\t%b\t%h", $time, reset, currentPC, nextPC, isJAL, isBranch, isJALR, imm);

    // Simulate JAL instruction
    isJAL = 1;
    imm = 32'h00000020; // Jump +32
    #10 
    isJAL = 0; // Clear after one cycle
    #10;
    //$display("%0dns\t%b\t%h\t%h\t%b\t%b\t%b\t%h", $time, reset, currentPC, nextPC, isJAL, isBranch, isJALR, imm);

    // Simulate Branch instruction
    isBranch = 1;
    branchConditiontrue = 1;
    imm = 32'hFFFFFFFC; // Jump -4 (signed immediate)
    #10 
    isBranch = 0;
    branchConditiontrue = 0;
    #10;
    //$display("%0dns\t%b\t%h\t%h\t%b\t%b\t%b\t%h", $time, reset, currentPC, nextPC, isJAL, isBranch, isJALR, imm);

    // Simulate JALR instruction
    isJALR = 1;
    imm = 32'h00000008; // +8
    #10 
    isJALR = 0;
    #10;
    //$display("%0dns\t%b\t%h\t%h\t%b\t%b\t%b\t%h", $time, reset, currentPC, nextPC, isJAL, isBranch, isJALR, imm);

    //$finish;
  end

endmodule
