module maindec(input logic [6:0] op,
               output logic [1:0] resultsrc,  // memtoreg
               output logic memwrite,branch,alusrc,
               output logic regwrite,jump,
               output logic [1:0] immsrc,
               output logic [1:0] aluop);
  
  logic [10:0] controls;
  
  assign {regwrite,immsrc,alusrc,branch,memwrite,resultsrc,jump,aluop}=controls;
  
  always_comb
    case(op)
      7'b0110011 : controls <= 11'b 1_xx_0_0_0_00_0_10;     // R-type
      7'b0010011 : controls <= 11'b 1_00_1_0_0_00_0_10;     // I-type
      7'b0000101 : controls <= 11'b 1_00_1_0_0_00_0_10;     // changes made
      7'b0000011 : controls <= 11'b 1_00_1_0_0_01_0_00;     // LW
      7'b0100011 : controls <= 11'b 0_01_1_0_1_00_0_00;     // SW
      7'b1100011 : controls <= 11'b 0_10_0_1_0_00_0_01;     // BEQ
      7'b1101111 : controls <= 11'b 1_11_0_0_0_10_1_00;     // JAL
      default :    controls <= 11'bx;
    endcase
endmodule