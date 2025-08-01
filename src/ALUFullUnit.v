module ALUFullUnit (
    input isALUimm,
    input [31:0] rs1, rs2_or_imm2, // rs2_or_imm2 is rs2 or sign-extended immediate value
    input [2:0] function_3_selector,
    input [6:0] function_7_selector,
    output reg [31:0] result,
    output zero
);

wire [3:0] ALUOpCode;

ALUDecoder decoder (
    .isALUimm(isALUimm),
    .function_3_selector(function_3_selector),
    .function_7_selector(function_7_selector),
    .ALU_operation_code(ALUOpCode)
);

ALU compute (
        .rs1(rs1),
        .rs2_imm2(rs2_or_imm2),
        .alu_operation_code(ALUOpCode),
        .result(result),
        .zero_case(zero)
    );


endmodule