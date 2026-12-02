`timescale 1ns / 1ps

module fetch(

input wire clk, rst, ex_mem_pc_src,
input wire [31:0] ex_mem_pc,
input wire PCWrite,
input wire IFIDWrite,
output wire [31:0] if_id_instr, 
output wire [31:0] if_id_npc
);

//internal
wire [31:0] pc_out,
pc_mux,
next_pc,
instr_data;

mux2to1 m0(
.y(pc_mux),
.a_true(ex_mem_pc),
.b_false(next_pc),
.sel(ex_mem_pc_src)
);

pc pc0(
.clk(clk),
.rst(rst),
.PCWrite(PCWrite),
.pc_in(pc_mux),
.pc_out(pc_out)
);

incrementer in0(
.pcin(pc_out),
.pcout(next_pc)
);

instrMem inMem0(
.clk(clk),
.rst(rst),
.addr(pc_out),
.data(instr_data)
);

ifIdLatch ifIdLatch0(
.clk(clk),
.rst(rst),
.IFIDWrite(IFIDWrite),
.pc_latch_in(next_pc),
.instr_in(instr_data),
.pc_latch_out(if_id_npc),
.instr_out(if_id_instr)
);


endmodule
