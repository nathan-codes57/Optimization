`timescale 1ns / 1ps

module RegFile (

input wire clk,
input wire [4:0] ReadReg1,
input wire [4:0] ReadReg2,
input wire [4:0] writeReg,
input wire [31:0] writeData,
input wire RegWrite,
output wire [31:0] Read1,
output wire [31:0] Read2

);

integer i;
reg [31:0] Reg [31:0];

initial begin
    
      for (i = 0; i < 32; i = i + 1) begin
            Reg[i] = 0;
      end
     


    $display("From Reg Memory:");
    for (i = 0; i < 6; i = i + 1)
    $display("\tReg[%0d] = %0h", i, Reg[i]);
    //Display Reg[0-5]
end

assign Read1 = Reg[ReadReg1];
assign Read2 = Reg[ReadReg2];

always @(negedge clk) begin
    if (RegWrite) begin
        Reg[writeReg] <= writeData;
    end 
end
   

endmodule