`timescale 1ns / 1ps
module forwardMuxA(
    input wire [31:0] ReadData1, WriteData, ALU_Result,
    input wire [1:0] ForwardA,
    output wire [31:0] muxAOutput
    );


assign muxAOutput = ForwardA[1]?(ForwardA[0]?ReadData1:WriteData):(ForwardA[0]?ALU_Result:ReadData1);
    
endmodule
