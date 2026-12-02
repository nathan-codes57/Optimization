//EX Hazard
`timescale 1ns / 1ps

module forward_unit (

input wire clk, rst
      input wire [4:0] IDEXRegisterRs, IDEXRegisterRt, MEMWBRegisterRd, EXMEMRegisterRd, //Instr 21:25, Instr 20:16, MemWriteReg from Memory & Writeback 4, FiveBitMuxOut from Execute 3
      input wire [1:0] EXMEMRegWrite, MEMWBRegWrite //WB Signals from EX/MEM Latch and MEM/WB Latch
      output wire [1:0] ForwardA, ForwardB
);

      always@* begin
      if (EXMEMRegWrite and (EXMEMRegisterRd != 5'b00000) and (EXMEMRegisterRd == IDEXRegisterRs))begin
      assign ForwardA = 2'b10;
      end
      
      if (EXMEMRegWrite and (EXMEMRegisterRd != 5'b00000) and (EXMEMRegisterRd == IDEXRegisterRt)) begin
      assign ForwardB = 2'b10;
      end
            
//MEM Hazard
      if (MEMWBRegWrite and (MEMWBRegisterRd != 5'b00000) and not(EXMEMRegWrite and (EXMEMRegisterRd != 5'b00000) and (EXMEMRegisterRd == IDEXRegisterRs)) and (MEMWBRegisterRd == IDEXRegisterRs)) begin
      assign ForwardA = 2'b01;
      end
                  
      if (MEMWBRegWrite and (MEMWBRegisterRd != 5'b00000) and not(EXMEMRegWrite and (EXMEMRegisterRd != 5'b00000) and (EXMEMRegisterRd == IDEXRegisterRt)) and (MEMWBRegisterRd == IDEXRegisterRt)) begin
      assign ForwardB = 2'b01;
      end
end          
            
endmodule
