`include "maindec.sv"
`include "aludec.sv"

module controller(input logic f7b5,
                  input logic [6:0] funct7,
                  input logic [2:0] funct3,
                  input logic [6:0] op,
                  input logic zero,
                  output logic [1:0] resultsrc,   // memtoreg
                  output logic memwrite,
                  output logic pcsrc,alusrc,
                  output logic regwrite,jump,
                  output logic [1:0] immsrc,
                  output logic [3:0] alucontrol);     // changes made
  
  logic [1:0] aluop;
  logic branch;
  
//   maindec md(op,resultsrc,memwrite,branch,alusrc,regdst,regwrite,jump,aluop);
  maindec md(op,resultsrc,memwrite,branch,alusrc,regwrite,jump,immsrc,aluop);
  aludec  ad(f7b5,op[5],funct7,funct3,aluop,alucontrol);  // changes made
  
  assign pcsrc = (branch & zero) | jump;
endmodule