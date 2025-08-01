module ProgramCounter (
    input clk, reset,
    input [31:0] PC_next,   // next program counter value from PCLogic
    output reg [31:0] PC    // current Program counter value
);

always @ (posedge clk) begin
    if(reset)
        PC <= 32'h00000000;
    else
        PC <= PC_next;
end
endmodule