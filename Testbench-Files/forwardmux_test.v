`timescale 1ns / 1ps

module forwardmux_test();

 reg clk;
 reg [31:0] ReadData1, WriteData, ALU_Result;
reg [1:0] ForwardA;

    wire [31:0] muxAOutput;

    forwardMuxA uut (
        .ReadData1(ReadData1), 
        .WriteData(WriteData), 
        .ALU_Result(ALU_Result),
        .ForwardA(ForwardA),
        .muxAOutput(muxAOutput)
    );
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        // Initialize inputs
        ReadData1 = 32'b11111111111111111111111111111111;
        WriteData = 32'b00000000000000000000000000000000;
        ALU_Result = 32'b10101010101010101010101010101010;
        ForwardA = 2'b00;
        
        #15;

        // Should see ReadData1/all 1s
        ForwardA = 2'b00;
        
        #15;
        
        // Should see ALU_Result/alternating 1s and 0s
        ForwardA = 2'b01;
        
        #15;
        
        //Should be WriteData/all 0s
        ForwardA = 2'b10;
        
        #15;
        

        $stop;
    end

endmodule
