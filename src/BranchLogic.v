module BranchLogic (
    input [31:0] rs1, rs2,
    input [2:0] function_3,
    output reg branchCondition
);

localparam BEQ = 3'b000;
localparam BNE = 3'b001;
localparam BLT = 3'b100;
localparam BGE = 3'b101;
localparam BLTU = 3'b110;
localparam BGEU = 3'b111;

always @(*) begin
   case (function_3)
        BEQ:
            branchCondition = (rs1 == rs2);
        BNE:
            branchCondition = (rs1 != rs2);
        BLT:
            branchCondition = ($signed(rs1) < $signed(rs2));
        BGE:
            branchCondition = ($signed(rs1) >= $signed(rs2));
        BLTU:
            branchCondition = ($unsigned(rs1) < $unsigned(rs2));
        BGEU:
            branchCondition = ($unsigned(rs1) >= $unsigned(rs2));
        default:
            branchCondition = 1'b0; 
    endcase 
end

endmodule
