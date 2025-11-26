module imem(input logic [5:0] a,   // changes made
            output logic [31:0] rd);
  
  logic [31:0] RAM [63:0];
  
//   initial 
//     begin
//     $readmemh("memfile.hex",RAM);
//     end
  
  initial begin
    RAM[0]=32'h00500093;     //         addi x1,x0,5
    RAM[1]=32'h00500113;     //         addi x2,x0,5
    RAM[2]=32'h00208363;     //         beq x1,x2,target
    RAM[3]=32'h00100193;     //         addi x2,x0,5
    RAM[4]=32'h00c0006f;     //         jal x0,done 
    RAM[5]=32'h00900193;     // target: addi x3,x0,9
    RAM[6]=32'h0040026f;     //         jal x4,done
    RAM[7]=32'h00700293;     // done  : addi x5,x0,7      // checked
    
//     RAM[0]=32'h00400193;     // addi x3,x0,4
//     RAM[1]=32'h04302223;     // sw x3,68(x0)
//     RAM[2]=32'h04402103;     // lw x2,68(x0)            // checked
   
//     RAM[0]=32'h00500113;     // addi x2,x0,5
//     RAM[1]=32'h00400193;     // addi x3,x0,4
//     RAM[2]=32'h023102b3;     // mul  x5,x2,x3           // checked
  
//     RAM[0]=32'h00500113;     // addi x2,x0,5
//     RAM[1]=32'h00400193;     // addi x3,x0,4
//     RAM[2]=32'h003122b3;     // slt  x5,x2,x3          // checked
    
//     RAM[0]=32'h00500113;     // addi x2,x0,5
//     RAM[1]=32'h00100193;     // addi x3,x0,1
//     RAM[2]=32'h003112b3;     // sll  x5,x2,x3         // checked
    
    
//     RAM[0]=32'h00c00193;     // addi x3,x0,12
//     RAM[1]=32'h00400213;     // addi x4,x0,4
//     RAM[2]=32'h0241c2b3;     // div  x5,x3,x4        // checked
    
//     RAM[0]=32'h00c00193;     // addi x3,x0,12
//     RAM[1]=32'h00400213;     // addi x4,x0,4
//     RAM[2]=32'h0241e2b3;     // rem  x5,x3,x4        // checked
    
//     RAM[0]=32'h00c00193;     // addi x3,x0,12
//     RAM[1]=32'h00400213;     // addi x4,x0,4
//     RAM[2]=32'h0041c333;     // xor  x6,x3,x4
//     RAM[3]=32'h0041e3b3;     //  or  x7,x3,x4
//     RAM[4]=32'h0041f433;     // and  x8,x3,x4       // checked
    
//     RAM[0]=32'h00c00193;     // addi x3,x0,12
//     RAM[1]=32'h0051c293;     // xori x5,x3,5
//     RAM[2]=32'h0031e313;     // ori x6,x3,3
//     RAM[3]=32'h0071f393;     // andi x7,x3,7           // checked
    
  end


  assign rd = RAM[a];           // changes made
endmodule