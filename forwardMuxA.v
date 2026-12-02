//connected to output of ID/EX Latch and inputs into ALU
`timescale 1ns / 1ps
module forwardMuxA(
    input wire [31:0] ReadData1, WriteData, ALU_Result,
    input wire [1:0] ForwardA,
    output reg [31:0] muxAOutput
    );
    
    always @(*)
    begin
    case(ForwardA)
        2'b00:muxAOutput = ReadData1;
        2'b10:muxAOutput = WriteData;
        2'b01:muxAOutput = ALU_Result;
        default: muxAOutput = ReadData1;
        endcase
    end
    
endmodule
