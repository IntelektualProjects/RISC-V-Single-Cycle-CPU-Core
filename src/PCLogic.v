module PCLogic (
    input [31:0] pc_in,
    input [31:0] imm,          // Sign-extended immediate value
    input [31:0] rs1,          // Value from register rs1 (used in JALR)
    input        isJAL,        
    input        isJALR,       
    input        isBranch,
    input        branchConditiontrue,   // if branch condition is true (then jumps to PC+imm12)
    output reg [31:0] pc_out   // Computed next PC value
);

  // Combinational block so that it runs whenever inputs change
  always @(*) begin
    if (isJAL)
      // JAL: jump to PC + imm20 (target address)
      pc_out = pc_in + imm;
    else if (isJALR)
      // For JALR: jump to (rs1 + imm) & ~1 (LSB is cleared to ensure 2-byte alignment)
      pc_out = (rs1 + imm) & ~32'h00000001;
    else if (isBranch & branchConditiontrue)
      // For branches: jump to PC + imm12 if the branch condition is true
      pc_out = pc_in + imm;
    else
      // Default case: move to next instruction (since RISC-V instructions are 4 bytes wide)
      pc_out = pc_in + 4;
  end
endmodule