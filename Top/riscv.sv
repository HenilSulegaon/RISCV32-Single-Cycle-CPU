`include "controller.sv"
`include "datapath.sv"

module riscv(input logic clk,reset,
             output logic [31:0] pc,
             input logic [31:0] instr,
             output logic memwrite,
             output logic [31:0] aluresult,writedata,
             input logic [31:0] readdata);
  
  logic alusrc,regwrite,jump;
  logic [1:0] resultsrc,immsrc;
  logic [3:0] alucontrol;
//   logic zero,pcsrc;
  
  controller CNTRL(instr[30],instr[31:25],instr[14:12],instr[6:0],zero,resultsrc,memwrite,pcsrc,alusrc,regwrite,jump,immsrc,alucontrol);   // changes made
  datapath   dp   (clk,reset,resultsrc,pcsrc,alusrc,regwrite,immsrc,alucontrol,zero,pc,instr,aluresult,writedata,readdata);
  
endmodule