module Registers (
    input clk,
    input writeSignal,
    input [31:0] writeData,
    input [4:0] rs1_addresses, rs2_addresses, rd_addresses,  // 5-bit register addresses (32 registers)
    output [31:0] rs1_contents, rs2_contents
);

    reg [31:0] registers [31:0];

    // read logic
    assign rs1_contents = (rs1_addresses != 0) ? registers[rs1_addresses]: 0;
    assign rs2_contents = (rs2_addresses != 0) ? registers[rs2_addresses]: 0;

    // write logic
    always @(posedge clk) begin
        if(writeSignal && (rd_addresses != 0))   // if writeSignal is on and the destination register is not 0x0 (zero reg)
            registers[rd_addresses] <= writeData;  // contents of writeData written into register
    end

endmodule