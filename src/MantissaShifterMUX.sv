module MantissaShifterMUX (
     input [9:0] MA, MB,
     input Cout,
     output logic [10:0] M
);
//select which mantissa is the smaller one
     always_comb
          case (Cout)
               1'b0: M = {1'b1,MA};
               1'b1: M = {1'b1,MB};
               default: M = 11'b0;
          endcase

endmodule