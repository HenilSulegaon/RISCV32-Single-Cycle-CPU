`include "immext.sv"
`include "regfile.sv"
`include "adder.sv"
`include "d_ff.sv"
`include "mux2.sv"
`include "mux3.sv"
`include "alu.sv"

module datapath(input logic clk,reset,
               input logic [1:0] resultsrc,   // memtoreg
               input logic pcsrc,alusrc,
               input logic regwrite,
               input logic [1:0] immsrc,
                input logic [3:0] alucontrol,   // changes made
               output logic zero,
               output logic [31:0] pc,
               input logic [31:0] instr,
               output logic [31:0] aluresult,writedata,
               input logic [31:0] readdata);
  
  logic [4:0] writereg;
  logic [31:0] pcnext,pcplus4,pcbranch;
  logic [31:0] immext;
  logic [31:0] srca,srcb;
  logic [31:0] result;
  
  // next PC logic
  d_ff #(32) PCreg(clk,reset,pcnext,pc);
  adder      PC4(pc,32'd4,pcplus4);
  adder      PCBRANCH(pc,immext,pcbranch);
  mux2 #(32) PCMUX(pcplus4,pcbranch,pcsrc,pcnext);
  
  // register file logic
  regfile rf(clk,regwrite,instr[19:15],instr[24:20],instr[11:7],result,srca,writedata);
  immext  ie(instr[31:7],immsrc,immext);
  
  // ALU logic
  mux2 #(32)  srcbmux(writedata,immext,alusrc,srcb);
  alu         ALU(srca,srcb,alucontrol,aluresult,zero);
  mux3 #(32)  resultmux(aluresult,readdata,pcplus4,resultsrc,result);
endmodule