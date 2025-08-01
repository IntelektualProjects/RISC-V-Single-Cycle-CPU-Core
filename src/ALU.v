module ALU (
    input [31:0] rs1,
    input [31:0] rs2_imm2,   // second register or sign-extended immediate value
    input [3:0] alu_operation_code, // 4-bit operation encoding 
    output reg [31:0] result,
    output zero_case
);

localparam ALU_ADD        = 4'b0000;  
localparam ALU_SUB        = 4'b0001;  
localparam ALU_AND        = 4'b0010;  
localparam ALU_OR         = 4'b1011;  
localparam ALU_XOR        = 4'b0100;  
localparam ALU_SLT        = 4'b0101;  
localparam ALU_SLL        = 4'b0110;  
localparam ALU_SRL        = 4'b0111;  
localparam ALU_SRA        = 4'b1000;
localparam ALU_SLTU       = 4'b1001;

always @(*) begin
    case (alu_operation_code)
        ALU_ADD:
            result = rs1 + rs2_imm2;
        ALU_SUB:
            result = rs1 + ((~rs2_imm2)+1);
        ALU_AND:
            result = rs1 & rs2_imm2;
        ALU_OR:
            result = rs1 | rs2_imm2;
        ALU_XOR:
            result = rs1 ^ rs2_imm2;
        ALU_SLT:  
            result = ($signed(rs1) < $signed(rs2_imm2)) ? 32'd1 : 32'd0; // SLT
// Shift amount extraction:
// For shift instructions (SLL, SRL, SRA), the amount to shift by is encoded
// in the lower 5 bits of the second operand (rs2 for R-type or immediate for I-type).
//
// Why lower 5 bits?
// Because 32-bit shifts only need 5 bits to represent shift counts from 0 to 31.
// The RISC-V spec defines shift amount fields to be 5 bits wide.
// -----------------------------------------------------------------------------
        ALU_SLL:  
            result = rs1 << rs2_imm2[4:0];        // SLL
        ALU_SRL:  
            result = rs1 >> rs2_imm2[4:0];        // SRL
        ALU_SRA:
            result = $signed(rs1) >>> rs2_imm2[4:0];  // SRA
        ALU_SLTU:
            result = ($unsigned(rs1) < $unsigned(rs2_imm2)) ? 32'b1 : 32'b0;
        
        default:  result = 32'd0;
    endcase
end

assign zero_case = (result == 32'b0);   // on state when result of any ALU operation is zero

endmodule