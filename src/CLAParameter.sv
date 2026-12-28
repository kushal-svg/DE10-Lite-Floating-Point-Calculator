module CLAParameter #(parameter N = 11)
(
     input [N-1:0] A,
     input [N-1:0] B,
     input OpCode,
     output [N-1:0] R,
     output Cout
);

     wire [N:0] C;
     wire [N-1:0] G, P, SUM;

     assign C[0] = OpCode; //opCode = 0 for addition, opCode = 1 for subtraction

     //Create the Full Adders
     genvar i;
     generate
          for (i=0; i<N; i=i+1)
          begin: FullAdderFor
               FullAdder FullAdder_inst
               (
                    .A(A[i]),
                    .B(B[i]),
                    .C(C[i]),
                    .Co(OpCode),
                    .R(SUM[i]),
                    .Cout()
               );
          end
     endgenerate

     genvar j;
     generate
          for (j=0; j<N; j=j+1)
          begin: TermGenerator
               assign G[j] = A[j] & B[j]; //Create the Generate (G) Terms: Gi=Ai*Bi
               assign P[j] = (A[j] | B[j]); //Create the Propagate Terms: Pi=Ai+Bi
               assign C[j+1] = G[j] | (P[j] & C[j]); //Create the Carry Terms
          end
     endgenerate

     assign R = SUM;
     assign Cout = C[N];

endmodule