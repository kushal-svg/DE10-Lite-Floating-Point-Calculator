//SystemVerilog behavioral model
module Four2OneMUX (
    input  logic A,
    input  logic B,
    input  logic [3:0] D0,
    input  logic [3:0] D1,
    input  logic [3:0] D2,
    input  logic [3:0] D3,
    output logic [3:0] Y);
          always_comb
               case ({B,A})
                    2'b00: Y = D0;
                    2'b01: Y = D1;
                    2'b10: Y = D2;
                    2'b11: Y = D3;
						  default: Y = 4'b0000;
               endcase
endmodule