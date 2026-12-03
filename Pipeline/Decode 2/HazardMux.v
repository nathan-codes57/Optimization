`timescale 1ns / 1ps

module HazardMux(

input stall,
input wire [5:0] opcode_in,
output wire [5:0] opcode_out

    );
    
wire [5:0] nop;

assign nop = 6'b100000;

assign opcode_out = stall ? nop : opcode_in;
    
endmodule
