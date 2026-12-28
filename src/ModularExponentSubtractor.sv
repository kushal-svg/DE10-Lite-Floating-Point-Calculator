module ModularExponentSubtractor (
     input [4:0] EA, EB,
     output [4:0] R,
     output Cout
);
     wire [4:0] difference;
     wire [5:0] magnitude;

     RCAddSub subtractor (1'b1, EA, EB, difference, Cout);

     twoSIGN #(.N(6)) twosComplement ({~Cout,difference}, magnitude);

     Two2OneMUX mux(Cout, magnitude[4:0], difference, R);

endmodule