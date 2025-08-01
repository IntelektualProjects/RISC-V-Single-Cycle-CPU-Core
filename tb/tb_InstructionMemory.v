`timescale 1ns/1ps

module tb_InstructionMemory;

  // Inputs
  reg [31:0] address;

  // Outputs
  wire [31:0] instruction;

  // Instantiate the InstructionMemory module
  InstructionMemory uut (
    .address(address),
    .instruction(instruction)
  );

  initial begin
    $dumpfile("output\\waveform.vcd");    // Tells the simulator to write waveform data to this file
    $dumpvars(0, tb_InstructionMemory);          // Dumps all variables from testbench module

    $display("===== Instruction Memory Test =====");
    $display("Reading from program.hex...\n");

    // Test a few instruction addresses
    address = 32'h00000000;  // Should read first instruction
    #10;
    $display("Address: 0x%h => Instruction: 0x%h", address, instruction);

    address = 32'h00000004;  // Second instruction
    #10;
    $display("Address: 0x%h => Instruction: 0x%h", address, instruction);

    address = 32'h00000008;  // Third instruction
    #10;
    $display("Address: 0x%h => Instruction: 0x%h", address, instruction);

    address = 32'h0000000C;  // Fourth instruction
    #10;
    $display("Address: 0x%h => Instruction: 0x%h", address, instruction);

    address = 32'h00000010;  // Out of range or uninitialized
    #10;
    $display("Address: 0x%h => Instruction: 0x%h", address, instruction);

    $finish;
  end

endmodule
