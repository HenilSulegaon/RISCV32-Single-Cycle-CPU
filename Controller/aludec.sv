module aludec(input logic f7b5,op5,
              input logic [6:0] funct7,     // changes made
              input logic [2:0] funct3,
              input logic [1:0] aluop,
              output logic [3:0] alucontrol);    // chnages made
  
  logic addSubType;
  assign addSubType = f7b5 & op5;
  
  always_comb
    case(aluop)
      2'b00 : alucontrol <= 4'b0010;    // add (lw,sw)
      2'b01 : alucontrol <= 4'b0110;    // sub (beq)
      2'b10 : begin
//
        if((funct3==3'h0)&&(funct7==7'h00))
          alucontrol <= 4'b0010;       // add
        else if((funct3==3'h0)&&(funct7==7'h20))
          alucontrol <= 4'b0110;      // sub
        else if((funct3==3'h0)&&(funct7==7'h01))
          alucontrol <= 4'b1100;      // mul
        else if((funct3==3'h4)&&(funct7==7'h01))
          alucontrol <= 4'b1101;      // div
        else if((funct3==3'h6)&&(funct7==7'h01))
          alucontrol <= 4'b1110;      // rem
        else if((funct3==3'h4)&&(funct7==7'h00))
          alucontrol <= 4'b0011;      // xor
        else if((funct3==3'h6)&&(funct7==7'h00))
          alucontrol <= 4'b0001;      // or
        else if((funct3==3'h7)&&(funct7==7'h00))
          alucontrol <= 4'b0000;      // and
        else if((funct3==3'h2)&&(funct7==7'h00))
          alucontrol <= 4'b0111;      // slt
        else if((funct3==3'h1)&&(funct7==7'h00))
          alucontrol <= 4'b1001;      // sll
        else if((funct3==3'h5)&&(funct7==7'h00))
          alucontrol <= 4'b1010;      // srl
        else if((funct3==3'h5)&&(funct7==7'h20))
          alucontrol <= 4'b1011;      // sra
        else if(funct3==3'h0)
          alucontrol <= 4'b0010;      // addi
        else if(funct3==3'h4)
          alucontrol <= 4'b0011;      // xori
        else if(funct3==3'h6)
          alucontrol <= 4'b0001;      // ori
        else if(funct3==3'h7)
          alucontrol <= 4'b0000;      // andi
        else if(funct3==3'h1)
          alucontrol <= 4'b0110;      // subi
        else if(funct3==3'h5)
          alucontrol <= 4'b1100;      // muli
        else if(funct3==3'h3)
          alucontrol <= 4'b1101;      // divi
        else
          alucontrol <= 4'bx;
      end
    endcase
endmodule