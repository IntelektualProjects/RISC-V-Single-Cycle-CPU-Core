`timescale 1ns / 1ps

module tb_Fetch_DecodeBlock;

    reg clk;
    reg reset;

    // Outputs from Fetch_DecodeBlock
    wire memRead;
    wire memWrite;
    wire regWrite;
    wire ALU_type;
    wire writeback_type;
    wire branchSignal;
    wire jumpSignal;
    wire [1:0] resultSrc;

    // Instantiate the DUT (Device Under Test)
    Fetch_DecodeBlock dut (
        .clk(clk),
        .reset(reset),
        .memRead(memRead),
        .memWrite(memWrite),
        .regWrite(regWrite),
        .ALU_type(ALU_type),
        .writeback_type(writeback_type),
        .branchSignal(branchSignal),
        .jumpSignal(jumpSignal),
        .resultSrc(resultSrc)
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
        if (cycle_count == 30) begin
            $display("20 clock cycles completed. Stopping simulation.");
            $finish;
        end
    end

    initial begin
        $dumpfile("output\\waveform.vcd");    // Tells the simulator to write waveform data to this file
        $dumpvars(0, tb_Fetch_DecodeBlock);          // Dumps all variables from testbench module

        // Initial values
        clk = 0;
        reset = 1;

        // Apply reset
        #10 reset = 0;
        #100;

        $finish;
    end

    // Optional monitoring of outputs
    initial begin
        $monitor("Time: %t | memRead: %b | memWrite: %b | regWrite: %b | ALU_type: %b | writeback_type: %b | branch: %b | jump: %b | resultSrc: %b",
                 $time, memRead, memWrite, regWrite, ALU_type, writeback_type, branchSignal, jumpSignal, resultSrc);
    end

endmodule
