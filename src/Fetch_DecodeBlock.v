module Fetch_DecodeBlock  (
    input clk, reset,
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

wire [31:0] PC_next;
wire [31:0] PC;

wire branchtrue;

ProgramCounter PC_value (
    .clk(clk), 
    .reset(reset),
    .PC_next(PC_next),
    .PC(PC) 
);

wire [31:0] instruction;

InstructionMemory instr_mem (
    .address(PC),
    .instruction(instruction)
);

wire [2:0] funct3;
wire [6:0] funct7;
wire [4:0] rd;
wire isLoad;
wire isALUimm;
wire isStore;
wire isALUreg;
wire isSystem;
wire isJAL;
wire isJALR;
wire isLUI;
wire isAUIPC;
wire isBranch;
wire isALU;

InstructionMemDecoder decode (
    .instruction(instruction),
    .function3_select(funct3),
    .function7_selector(funct7),
    .rd(rd),
    .isLoad(isLoad),
    .isALUimm(isALUimm),
    .isStore(isStore),
    .isALUreg(isALUreg),
    .isSystem(isSystem),
    .isJAL(isJAL),
    .isJALR(isJALR),
    .isLUI(isLUI),
    .isAUIPC(isAUIPC),
    .isBranch(isBranch),
    .isALU(isALU)
);

ControlUnit cu (
    .isLoad(isLoad),
    .isALUimm(isALUimm),
    .isStore(isStore),
    .isALUreg(isALUreg),
    .isSystem(isSystem),
    .isJAL(isJAL),
    .isJALR(isJALR),
    .isLUI(isLUI),
    .isAUIPC(isAUIPC),
    .isBranch(isBranch),
    .branchConditionTrue(branchtrue),

    .memRead(memRead),
    .memWrite(memWrite),
    .regWrite(regWrite),
    .ALU_type(ALU_type),
    .writeback_type(writeback_type),
    .branchSignal(branchSignal),
    .jumpSignal(jumpSignal),
    .resultSrc(resultSrc) 
);

// === Sign Extender ===
wire [31:0] imm;

SignExtender imm_extender (
    .instruction(instruction),
    .imm_out(imm)
);

// === ALU and Data Memory wires ===
wire [31:0] alu_result;
wire zero_case;
wire [31:0] readDataFromMem;

// === ALU Unit ===
// FIXED: ALU rs2 input should be based on ALU_type
wire [31:0] alu_rs2_input = (ALU_type) ? imm : rs2_val;

ALUFullUnit alu (
    .isALUimm(isALUimm),
    .rs1(rs1_val), 
    .rs2_or_imm2(alu_rs2_input),  // FIXED: use muxed input
    .function_3_selector(funct3),
    .function_7_selector(funct7),
    .result(alu_result),
    .zero(zero_case)
);

// === Data Memory ===
DataMemory dm(
    .clk(clk),
    .memRead(memRead),
    .memWrite(memWrite),
    .address(alu_result),        // FIXED: ALU computes memory address
    .writeData(rs2_val),         // FIXED: rs2 contains data to write
    .readData(readDataFromMem)   // FIXED: use correct wire name
);

// === Register File ===
wire [31:0] rs1_val, rs2_val;
wire [4:0] rs1_addr = instruction[19:15];
wire [4:0] rs2_addr = instruction[24:20];
wire [4:0] rd_addr  = instruction[11:7];

// FIXED: Writeback multiplexer with proper variable names
wire [31:0] writeData;
assign writeData = (resultSrc == 2'b10) ? (PC + 32'd4) :        // JAL/JALR: return address
                   (resultSrc == 2'b01) ? readDataFromMem :      // Load: memory data
                   (resultSrc == 2'b00) ? alu_result :           // ALU result
                   (resultSrc == 2'b11) ? (PC + imm) :           // AUIPC: PC + immediate
                   32'h00000000;                                 // Default case

Registers reg_file (
    .clk(clk),
    .writeSignal(regWrite),
    .writeData(writeData),
    .rs1_addresses(rs1_addr),
    .rs2_addresses(rs2_addr),
    .rd_addresses(rd_addr),
    .rs1_contents(rs1_val),
    .rs2_contents(rs2_val)
);

BranchLogic bl (
    .rs1(rs1_val), 
    .rs2(rs2_val),
    .function_3(funct3),
    .branchCondition(branchtrue)
);

// === PC Logic ===
PCLogic pc_logic_inst (
    .pc_in(PC),
    .imm(imm),
    .rs1(rs1_val),
    .isJAL(isJAL),
    .isJALR(isJALR),
    .isBranch(isBranch),
    .branchConditiontrue(branchtrue),
    .pc_out(PC_next)
);

endmodule