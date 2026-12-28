module ExponentINCMUX (
     input [4:0] EA, EB,
     input Cout,
     output logic [4:0] E
);
//selects the bigger exponent number
     always_comb
          case (Cout)
               1'b0: E = EB; 
               1'b1: E = EA;
               default: E = 5'b0;
          endcase

endmodule