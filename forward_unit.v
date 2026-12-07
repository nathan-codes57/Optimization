`timescale 1ns / 1ps

module forward_unit (

input wire clk,
      input wire [4:0] IDEXRegisterRs, IDEXRegisterRt, MEMWBRegisterRd, EXMEMRegisterRd, //Instr 21:25, Instr 20:16, MemWriteReg from Memory & Writeback 4, FiveBitMuxOut from Execute 3
      input wire [1:0] EXMEMRegWrite,
      input wire MEMWBRegWrite, //WB Signals from EX/MEM Latch and MEM/WB Latch
      output reg [1:0] ForwardA, ForwardB
);

//EX Hazard
always @* begin

  ForwardA = 2'b00;
  ForwardB = 2'b00;

  if      (EXMEMRegWrite && EXMEMRegisterRd != 0 && EXMEMRegisterRd == IDEXRegisterRs) ForwardA = 2'b10;
  else if (MEMWBRegWrite && MEMWBRegisterRd != 0 && MEMWBRegisterRd == IDEXRegisterRs) ForwardA = 2'b01;

  if      (EXMEMRegWrite && EXMEMRegisterRd != 0 && EXMEMRegisterRd == IDEXRegisterRt) ForwardB = 2'b10;
  else if (MEMWBRegWrite && MEMWBRegisterRd != 0 && MEMWBRegisterRd == IDEXRegisterRt) ForwardB = 2'b01;
end     
            
endmodule