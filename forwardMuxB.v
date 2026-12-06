`timescale 1ns / 1ps
module forwardMuxB(
    input wire [31:0] ReadData2, WriteData, ALU_Result,
    input wire [1:0] ForwardB,
    output wire [31:0] muxBOutput
    );


assign muxBOutput = ForwardB[1]?(ForwardB[0]?ReadData2:WriteData):(ForwardB[0]?ALU_Result:ReadData2);
    
endmodule
