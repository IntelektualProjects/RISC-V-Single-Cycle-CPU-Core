module DataMemory(
    input clk,
    input memRead,  // read memory enable
    input memWrite, // write memory enable
    input [31:0] address, // address computed by ALU
    input [31:0] writeData, // data to be written to memory
    output reg [31:0] readData // data to be read out (load instructions)
);
// 4kB of data memory
reg [31:0] dmem [1023:0];

// Synchronous Write at posedge of clk
always @(posedge clk) begin
    if(memWrite)
        dmem[address[31:2]] <= writeData; 
end

// Combinational readData for immediate use in write-back
assign readData = (memRead) ? dmem[address[31:2]] : 32'b0;
endmodule