module floating_point_adder (
     input [15:0] A, B,
     output [15:0] R
);
     wire [4:0] EA, EB;       //Input exponents
     wire [9:0] MA, MB;       //Input mantissas

     wire [4:0] Shift;        //Exponent difference
     wire Cout;               //Exponent subtractor carry

     wire [10:0] M;
     wire [10:0] M1, M2;      //Aligned mantissas

     wire [4:0] E;            //Larger exponent
     wire [10:0] SUM;         //Mantissa sum
     wire Carry;              //Mantissa adder carry

     wire [4:0] ER;           //Result exponent
     wire [9:0] MR;           //Result mantissa

     //Extract exponents
     assign EA = A[14:10];
     assign EB = B[14:10];

     //Extract mantissas
     assign MA = A[9:0];
     assign MB = B[9:0];

     //Calculate absolute exponent difference
     ModularExponentSubtractor exponentSubtractor (EA, EB, Shift, Cout);

     //Select mantissa with smaller exponent
     MantissaShifterMUX mantissaShifterMUX (MA, MB, Cout, M);

     //Shift mantissa to align exponents
     MantissaRightShifter mantissaRightShifter (M, Shift, M1);

     //Select mantissa with larger exponent
     MantissaAdderMUX mantissaAdderMUX (MA, MB, Cout, M2);

     //Select larger exponent
     ExponentINCMUX exponentINCMUX (EA, EB, Cout, E);

     //Add aligned mantissas
     CLAParameter #(.N(11)) mantissaAdder (M1, M2, 1'b0, SUM, Carry);

     //Increment exponent if carry is generated
     ControlledexponentIncrementor exponentIncrementor (Carry, E, ER);

     //Normalize mantissa
     MantissaNormalizer mantissaNormalizer (SUM, Carry, MR);

     //Combine sign, exponent and mantissa
     assign R = {1'b0,ER,MR};

endmodule