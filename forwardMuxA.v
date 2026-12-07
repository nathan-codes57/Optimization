`timescale 1ns / 1ps

module forwardMuxA(
    input wire [31:0] ReadData1, WriteData, ALU_Result,
    input wire [1:0] ForwardA,
    output wire [31:0] muxAOutput
    );


assign muxAOutput = (ForwardA == 2'b10) ? ALU_Result :
                    (ForwardA == 2'b01) ? WriteData  :
                                          ReadData1;

endmodule