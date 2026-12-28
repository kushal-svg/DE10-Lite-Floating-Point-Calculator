module ControlledexponentIncrementor
(
     input select,
     input [4:0] E,
     output [4:0] out
);

     wire [4:0] w;
     wire [4:0] Cin;

     assign w = (select==1'b1)?1:0;

     halfADDER H(out[0],Cin[0],E[0],w[0]);

     genvar j;
     generate
     begin
          for(j=1;j<5;j=j+1)
          begin: name
               FAbehavSV F1(E[j],w[j],Cin[j-1],out[j],Cin[j]);
          end
     end
     endgenerate

endmodule