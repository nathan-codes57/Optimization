`timescale 1ns / 1ps

module HDU(

input wire IDEXMemRead,
input wire [4:0] IFIDrt,
input wire [4:0] IDEXrt,
input wire [4:0] IFIDrs,
output wire hazardmux,
output wire PCWrite,
output wire IFIDWrite

    );
    
wire stall;

assign stall = IDEXMemRead && ((IDEXrt == IFIDrs) || (IDEXrt == IFIDrt));
assign PCWrite   = ~stall;
assign IFIDWrite = ~stall;
assign hazardmux = stall;    
    
endmodule
