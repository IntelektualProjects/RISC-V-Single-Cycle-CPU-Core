module ControlUnit (
    input isLoad,
    input isALUimm,
    input isStore,
    input isALUreg,
    input isSystem,
    input isJAL,
    input isJALR,
    input isLUI,
    input isAUIPC,
    input isBranch,
    input branchConditionTrue,

    output reg memRead,   // memory read-enable
    output reg memWrite,   // memory write enable
    output reg regWrite,   // register write enable
    output reg ALU_type,   // ALU rs2 type: 0 -> reg, 1 -> imm
    output reg writeback_type, // write-back data type: 0 -> ALU result, 1 -> memory
    output reg branchSignal,  // go signal for branch instruction
    output reg jumpSignal, // go signal for JAL/JALR instruction
    output reg [1:0] resultSrc // result source of instruction:
                               // 00 = ALU result
                               // 01 = Data memory
                               // 10 = PC + 4 (JAL/JALR)
                               // 11 = PC + imm (AUIPC)
);

always @(*) begin
    memRead = 0;
    memWrite = 0;
    regWrite = 0;
    ALU_type = 0;
    writeback_type = 0;
    branchSignal = 0;
    jumpSignal = 0;
    resultSrc = 2'b00;  // default at ALU result

// load instruction reads bits from memory and stores in register rd
    if (isLoad) begin
        memRead = 1;
        regWrite = 1;
        ALU_type = 1;        // immediate value used
        writeback_type = 1;  // memory output for load command
        resultSrc = 2'b01;
    end
    // Store instruction takes bytes from register and places into aligned memory 
    else if (isStore) begin
        memWrite = 1;
        ALU_type = 1;   // dealing with immediate values
    end
    else if(isAUIPC) begin
        regWrite = 1;
        ALU_type = 1;   // ALU does PC + imm
        resultSrc = 2'b11; 
    end
    // Jump instructions first save return address to register, then add imm to PC counter and go
    else if (isJAL | isJALR) begin
        jumpSignal = 1;
        regWrite = 1;
        resultSrc = 2'b10;
    end
    else if(isALUimm | isALUreg) begin
        regWrite = 1;
        ALU_type = (isALUimm) ? 1: 0;
        resultSrc = 2'b00;  // ALU mathematics result
    end
    else if(isBranch) begin
        branchSignal = branchConditionTrue;
    end
    // LUI instruction loads upper bits into register
    else if (isLUI) begin
        regWrite = 1;
        ALU_type = 1;
        resultSrc = 2'b00;  // ALU output = imm << 12
    end 
    // System Calls (Have not implemented yet)
    else if(isSystem) begin
        regWrite = 0;
    end

end

endmodule