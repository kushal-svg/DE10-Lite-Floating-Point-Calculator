module FullAdder (
     input A, B, C, Co,
     output R, Cout
);

     FAbehavSV FA (A, B ^ Co, C, R, Cout);

endmodule