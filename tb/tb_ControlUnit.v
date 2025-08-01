module tb_ControlUnit;

    // Inputs
    reg isLoad, isALUimm, isStore, isALUreg, isSystem;
    reg isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue;

    // Outputs
    wire memRead, memWrite, regWrite;
    wire ALU_type, writeback_type;
    wire branchSignal, jumpSignal;
    wire [1:0] resultSrc;

    // Instantiate the Unit Under Test (UUT)
    ControlUnit uut (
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
        .branchConditionTrue(branchConditionTrue),
        .memRead(memRead),
        .memWrite(memWrite),
        .regWrite(regWrite),
        .ALU_type(ALU_type),
        .writeback_type(writeback_type),
        .branchSignal(branchSignal),
        .jumpSignal(jumpSignal),
        .resultSrc(resultSrc)
    );

    initial begin
        $dumpfile("output\\waveform.vcd");    // Tells the simulator to write waveform data to this file
        $dumpvars(0, tb_ControlUnit);          // Dumps all variables from testbench module


        $display("===== Control Unit Test =====");

        // Test 1: Load Instruction
        {isLoad, isStore, isALUimm, isALUreg, isSystem, isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue} = 11'b10000000000;
        #10 $display("Load -> memRead=%b, regWrite=%b, ALU_type=%b, writeback_type=%b, resultSrc=%b", 
            memRead, regWrite, ALU_type, writeback_type, resultSrc);

        // Test 2: Store Instruction
        {isLoad, isStore, isALUimm, isALUreg, isSystem, isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue} = 11'b01000000000;
        #10 $display("Store -> memWrite=%b, ALU_type=%b", memWrite, ALU_type);

        // Test 3: ALU Immediate
        {isLoad, isStore, isALUimm, isALUreg, isSystem, isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue} = 11'b00100000000;
        #10 $display("ALU Imm -> regWrite=%b, ALU_type=%b, resultSrc=%b", regWrite, ALU_type, resultSrc);

        // Test 4: Branch True
        {isLoad, isStore, isALUimm, isALUreg, isSystem, isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue} = 11'b00000000011;
        #10 $display("Branch -> branchSignal=%b", branchSignal);

        // Test 5: AUIPC
        {isLoad, isStore, isALUimm, isALUreg, isSystem, isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue} = 11'b00000000100;
        #10 $display("AUIPC -> regWrite=%b, ALU_type=%b, resultSrc=%b", regWrite, ALU_type, resultSrc);

        // Test 6: LUI
        {isLoad, isStore, isALUimm, isALUreg, isSystem, isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue} = 11'b00000001000;
        #10 $display("LUI -> regWrite=%b, ALU_type=%b, resultSrc=%b", regWrite, ALU_type, resultSrc);

        // Test 7: JAL
        {isLoad, isStore, isALUimm, isALUreg, isSystem, isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue} = 11'b00000100000;
        #10 $display("JAL -> regWrite=%b, jump_signal=%b, resultSrc=%b", regWrite, jumpSignal, resultSrc);

        // Test 8: JALR
        {isLoad, isStore, isALUimm, isALUreg, isSystem, isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue} = 11'b00000010000;
        #10 $display("JALR -> regWrite=%b, jumpSignal=%b, resultSrc=%b", regWrite, jumpSignal, resultSrc);

        // Test 9: System
        {isLoad, isStore, isALUimm, isALUreg, isSystem, isJAL, isJALR, isLUI, isAUIPC, isBranch, branchConditionTrue} = 11'b00001000000;
        #10 $display("System -> regWrite=%b", regWrite);

        $finish;
    end

endmodule
