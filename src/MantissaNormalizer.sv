module MantissaNormalizer (
     input [10:0] M,
     input Cout,
     output logic [9:0] Y
);

			wire [9:0] Normalized;
			genvar i;
			
			generate
			 
			 //Shift right by 1
          for(i=0;i<10;i=i+1)
          begin: Stage1
               Two2OneMUX #(.N(1)) MUX (Cout, M[i], M[i+1], Normalized[i]);
          end
			 
			endgenerate
			
			assign Y = Normalized + (Cout & M[0]);
			

endmodule