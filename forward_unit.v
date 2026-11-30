//EX Hazard
if (EX/MEM.RegWrite and (EX/MEM.RegisterRd) and (EX/MEM.RegisterRd == ID/EX.RegisterRs))
      assign ForwardA = 10;

if (EX/MEM.RegWrite and (EX/MEM.RegisterRd) and (EX/MEM.RegisterRd == ID/EX.RegisterRt))
      assign ForwardB = 10;

//MEM Hazard
if (MEM/WB.RegWrite and (MEM/WB.RegisterRd) and not((EX/MEM.RegWrite and (EX/MEM RegisterRd) and (EX/MEM.RegisterRd != ID/EX.RegisterRs)) and (MEM/WB.RegisterRd == ID/EX.RegisterRs))
      assign ForwardA = 01;

if (MEM/WB.RegWrite and (MEM/WB.RegisterRd) and not(EX/MEM.RegWrite and (EX/MEM.RegisterRd) and (EX/MEM.RegisterRd != ID/EX.RegisterRt)) and (MEM/WB.RegisterRd == ID/EX.RegisterRt))
      assign ForwardB = 01;
