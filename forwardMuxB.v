`timescale 1ns / 1ps

module forwardMuxB(
    input wire [31:0] ReadData2, WriteData, ALU_Result,
    input wire [1:0] ForwardB,
    output wire [31:0] muxBOutput
    );


assign muxBOutput = (ForwardB == 2'b10) ? ALU_Result :
                    (ForwardB == 2'b01) ? WriteData  :
                                          ReadData2;
    
endmodule