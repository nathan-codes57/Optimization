//EX Hazard
`timescale 1ns / 1ps

module forward_unit (

input wire clk, rst
      input wire [4:0] ID-EX-RegisterRs, ID-EX-RegisterRt, MEM-WB-RegWrite, EX-MEM-RegisterRd,
      input wire [1:0] EX-MEM-RegWrite, MEM-WB-RegWrite
);

      if (EX-MEM-RegWrite and (EX-MEM-RegisterRd != 4'b0000) and (EX-MEM-RegisterRd == ID-EX-RegisterRs))
      assign ForwardA = 10;

      if (EX-MEM-RegWrite and (EX-MEM-RegisterRd != 4'b0000) and (EX-MEM-RegisterRd == ID-EX-RegisterRt))
      assign ForwardB = 10;

//MEM Hazard
      if (MEM-WB-RegWrite and (MEM-WB-RegisterRd != 4'b0000) and not((EX-MEM-RegWrite and (EX-MEM-RegisterRd) and (EX-MEM-RegisterRd != ID-EX-RegisterRs)) and (MEM-WB-RegisterRd == ID-EX-RegisterRs))
      assign ForwardA = 01;

          if (MEM-WB-RegWrite and (MEM-WB-RegisterRd != 4'b000) and not(EX-MEM-RegWrite and (EX-MEM-RegisterRd) and (EX-MEM-RegisterRd != ID-EX-RegisterRt)) and (MEM-WB-RegisterRd == ID-EX-RegisterRt))
      assign ForwardB = 01;

endmodule
