//SystemVerilog behavioral model
module Two2OneMUX #(parameter N = 5) (
    input  logic A,
    input  logic [N-1:0] D0,
    input  logic [N-1:0] D1,
    output logic [N-1:0] Y);

          always_comb
               case (A)
                    1'b0: Y = D0;
                    1'b1: Y = D1;
                    default: Y = 0;
               endcase
endmodule