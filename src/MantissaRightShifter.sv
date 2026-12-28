module MantissaRightShifter (
     input [10:0] M,
     input [4:0] Shift,
     output [10:0] Y
);

     wire [10:0] row16, row8, row4, row2;
     genvar i;

     generate

          //Shift right by 16
          for(i=0;i<11;i=i+1)
          begin: Stage16
               Two2OneMUX #(.N(1)) MUX (Shift[4], M[i], 1'b0, row16[i]);
          end

          //Shift right by 8
          for(i=0;i<3;i=i+1)
          begin: Stage8
               Two2OneMUX #(.N(1)) MUX (Shift[3], row16[i], row16[i+8], row8[i]);
          end

          for(i=3;i<11;i=i+1)
          begin: Stage8Zero
               Two2OneMUX #(.N(1)) MUX (Shift[3], row16[i], 1'b0, row8[i]);
          end

          //Shift right by 4
          for(i=0;i<7;i=i+1)
          begin: Stage4
               Two2OneMUX #(.N(1)) MUX (Shift[2], row8[i], row8[i+4], row4[i]);
          end

          for(i=7;i<11;i=i+1)
          begin: Stage4Zero
               Two2OneMUX #(.N(1)) MUX (Shift[2], row8[i], 1'b0, row4[i]);
          end

          //Shift right by 2
          for(i=0;i<9;i=i+1)
          begin: Stage2
               Two2OneMUX #(.N(1)) MUX (Shift[1], row4[i], row4[i+2], row2[i]);
          end

          for(i=9;i<11;i=i+1)
          begin: Stage2Zero
               Two2OneMUX #(.N(1)) MUX (Shift[1], row4[i], 1'b0, row2[i]);
          end

          //Shift right by 1
          for(i=0;i<10;i=i+1)
          begin: Stage1
               Two2OneMUX #(.N(1)) MUX (Shift[0], row2[i], row2[i+1], Y[i]);
          end

          Two2OneMUX #(.N(1)) MUX1Zero (Shift[0], row2[10], 1'b0, Y[10]);

     endgenerate

endmodule