`timescale 1ns/1ps

module tb_DataMemory;

    // Inputs
    reg clk;
    reg memRead;
    reg memWrite;
    reg [31:0] address;
    reg [31:0] writeData;

    // Output
    wire [31:0] readData;

    // Instantiate DataMemory
    DataMemory uut (
        .clk(clk),
        .memRead(memRead),
        .memWrite(memWrite),
        .address(address),
        .writeData(writeData),
        .readData(readData)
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

    initial begin
        $dumpfile("output\\waveform.vcd");    // Tells the simulator to write waveform data to this file
        $dumpvars(0, tb_DataMemory);          // Dumps all variables from testbench module

        $display("===== DataMemory Test =====");

        // Initialize inputs
        clk = 0;
        memRead = 0;
        memWrite = 0;
        address = 0;
        writeData = 0;

        // === WRITE TEST ===
        $display("\n-- Write 32'hDEADBEEF to address 0x08 --");
        address = 32'h00000008;      // Word-aligned address
        writeData = 32'hDEADBEEF;
        memWrite = 1;
        #10;                         // One clock cycle
        memWrite = 0;

        // === READ TEST ===
        $display("\n-- Read from address 0x08 --");
        memRead = 1;
        #1;                          // Small delay for combinational read
        $display("ReadData: 0x%h (Expected: 0xDEADBEEF)", readData);
        memRead = 0;

        // === Second Write and Read ===
        $display("\n-- Write 32'hCAFEBABE to address 0x0C --");
        address = 32'h0000000C;
        writeData = 32'hCAFEBABE;
        memWrite = 1;
        #10;
        memWrite = 0;

        $display("\n-- Read from address 0x0C --");
        memRead = 1;
        #1;
        $display("ReadData: 0x%h (Expected: 0xCAFEBABE)", readData);
        memRead = 0;

        // === Test Read from Uninitialized Address ===
        $display("\n-- Read from uninitialized address 0x10 --");
        address = 32'h00000010;
        memRead = 1;
        #1;
        $display("ReadData: 0x%h (Expected: possibly 0)", readData);
        memRead = 0;

        $display("\n===== Test Complete =====");
        $finish;
    end
endmodule
