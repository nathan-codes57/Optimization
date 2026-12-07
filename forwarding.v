`timescale 1ns / 1ps

module forwarding(
input wire [1:0] wb_ctlout, //WB Signals from EX/MEM Latch and MEM/WB Latch
input wire MEM_WB_memtoreg,
input wire [31:0] ReadData1, ReadData2, WriteData, ALU_Result, Instruction,
input wire [5:0] five_bit_muxout, WriteReg,
output wire [31:0] muxAOutput, muxBOutput
    );

wire [1:0] ForwardA, ForwardB;

forward_unit op6(
.IDEXRegisterRs(Instruction[25:21]),
.IDEXRegisterRt(Instruction[20:16]),
.MEMWBRegisterRd(WriteReg),
.EXMEMRegisterRd(five_bit_muxout),
.EXMEMRegWrite(wb_ctlout),
.MEMWBRegWrite(MEM_WB_memtoreg), 
.ForwardA(ForwardA),
.ForwardB(ForwardB)
//.what it is called in the source file(name in this file)
);

forwardMuxA op7(
.ReadData1(ReadData1), 
.WriteData(WriteData),
.ALU_Result(ALU_Result),
.ForwardA(ForwardA),
.muxAOutput(muxAOutput)
//.what it is called in the source file(name in this file) 
);

forwardMuxB op8(
.ReadData2(ReadData2), 
.WriteData(WriteData),
.ALU_Result(ALU_Result),
.ForwardB(ForwardB),
.muxBOutput(muxBOutput)
//.what it is called in the source file(name in this file)
);
endmodule