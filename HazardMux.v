`timescale 1ns / 1ps

module HazardMux(

input stall,
input wire [5:0] opcode_in,
input wire [5:0] nop,
output wire [5:0] opcode_out

    );
    
assign nop = 100000;

assign opcode_out = stall ? nop : opcode_in;
    
endmodule
