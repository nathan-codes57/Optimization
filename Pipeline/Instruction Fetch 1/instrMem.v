`timescale 1ns / 1ps

module instrMem(
    input wire clk, rst, 
    input wire [31:0] addr,
    output wire [31:0] data
);
    
    integer i;
    reg [31:0] mem [0:255];
    
    initial begin
    
        $readmemb("instr.txt",mem);
        for (i = 24; i < 256; i = i + 1)
        mem[i] = 32'h80000000;
     
        end 
           
        assign data = mem[addr[7:0]];
        
endmodule
