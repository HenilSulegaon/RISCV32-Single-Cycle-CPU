module alu #(parameter WIDTH=32)
  (input logic [WIDTH-1:0]a,b,
   input logic [3:0] alu_cntrl,
   output logic [WIDTH-1:0] alu_out,
   output logic zero
);
  
  assign zero = (!alu_out);
  
  always_ff @(a,b,alu_cntrl)
    begin
      case(alu_cntrl)
        4'b0010 : alu_out <= a + b;     // ADD
        4'b0110 : alu_out <= a - b;     // SUB
        4'b1100 : alu_out <= a * b;     // MUL
        4'b1101 : alu_out <= a / b;     // DIV
        4'b1110 : alu_out <= a % b;     // REM
        4'b0011 : alu_out <= a ^ b;     // XOR
        4'b0001 : alu_out <= a | b;     // OR
        4'b0000 : alu_out <= a & b;     // AND
        4'b0111 : alu_out <= (a < b)?1:0;     // SLT
        4'b1001 : alu_out <= a << b;     // SLL
        4'b1010 : alu_out <= a >> b;     // SRL
        4'b1011 : alu_out <= a >>> b;     // SRA
        default : alu_out <= 0;
      endcase
    end
endmodule