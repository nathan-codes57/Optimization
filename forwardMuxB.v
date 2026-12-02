// uses outputs from ID/EX Latch and same inputs from forwardMuxA, output goes into ALU as well
`timescale 1ns / 1ps
module forwardMuxB(
    input wire [31:0] ReadData2, WriteData, ALU_Result,
    input wire [1:0] ForwardB,
    output reg [31:0] muxBOutput
    );
    
    always @(*)
    begin
    case(ForwardB)
        2'b00:muxBOutput = ReadData2;
        2'b10:muxBOutput = WriteData;
        2'b01:muxBOutput = ALU_Result;
        default: muxBOutput = ReadData2;
        endcase
    end
    
endmodule
