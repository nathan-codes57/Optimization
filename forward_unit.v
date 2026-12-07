`timescale 1ns / 1ps

module forward_unit (

input wire clk,
      input wire [4:0] IDEXRegisterRs, IDEXRegisterRt, MEMWBRegisterRd, EXMEMRegisterRd, //Instr 21:25, Instr 20:16, MemWriteReg from Memory & Writeback 4, FiveBitMuxOut from Execute 3
      input wire [1:0] EXMEMRegWrite,
      input wire MEMWBRegWrite, //WB Signals from EX/MEM Latch and MEM/WB Latch
      output reg [1:0] ForwardA, ForwardB
);

//EX Hazard
      always@* begin
      if (EXMEMRegWrite && (EXMEMRegisterRd != 5'b00000) && (EXMEMRegisterRd == IDEXRegisterRs))begin
      assign ForwardA = 2'b10;
      assign ForwardB = 2'b00;
      end
      
      else if (EXMEMRegWrite && (EXMEMRegisterRd != 5'b00000) && (EXMEMRegisterRd == IDEXRegisterRt)) begin
      assign ForwardB = 2'b10;
      assign ForwardA = 2'b00;
      end
         
//MEM Hazard
      else if (MEMWBRegWrite && (MEMWBRegisterRd != 5'b00000) && ~(EXMEMRegWrite && (EXMEMRegisterRd != 5'b00000) && (EXMEMRegisterRd == IDEXRegisterRs)) && (MEMWBRegisterRd == IDEXRegisterRs)) begin
      assign ForwardA = 2'b01;
      assign ForwardB = 2'b00;
      end
                  
      else if (MEMWBRegWrite && (MEMWBRegisterRd != 5'b00000) && ~(EXMEMRegWrite && (EXMEMRegisterRd != 5'b00000) && (EXMEMRegisterRd == IDEXRegisterRt)) && (MEMWBRegisterRd == IDEXRegisterRt)) begin
      assign ForwardB = 2'b01;
      assign ForwardA = 2'b00;
      end
      
      else begin
      assign ForwardA = 2'b00;
      assign ForwardB = 2'b00;
      end
end          
            
endmodule
