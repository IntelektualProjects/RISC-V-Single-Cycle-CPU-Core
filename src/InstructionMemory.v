module InstructionMemory(
    input [31:0] address,
    output [31:0] instruction
);
// instantiate read-only memory (ROM) and load program into it
// 1024 words of 32 bits (4kB) for initial testing
reg [31:0] mem [1023:0];

// load program.hex file into ROM sequentially
initial begin
    $readmemh("src\\program.hex", mem);
end

assign instruction = mem[address[31:2]];

endmodule


