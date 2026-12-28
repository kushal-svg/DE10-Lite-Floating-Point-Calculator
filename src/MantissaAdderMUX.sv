module MantissaAdderMUX (
     input [9:0] MA, MB,
     input Cout,
     output logic [10:0] M
);

//selects the mantissa with greater exponent
     always_comb
          case (Cout)
               1'b0: M = {1'b1,MB};
               1'b1: M = {1'b1,MA};
               default: M = 11'b0;
          endcase

endmodule