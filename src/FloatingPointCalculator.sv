module FloatingPointCalculator (
     input Clock,
     input Reset,
     input Key2, Key3, Key4,
     input [3:0] row,
     output [3:0] col,
     output [6:0] SEG,
     output [3:0] CAT
);

     wire [15:0] KeypadInput;
     wire [3:0] value;
     wire trig;

     wire [15:0] A, B, R;
     wire [15:0] Result;
     wire [15:0] Display;

     wire [31:0] Q;
     wire [1:0] DigitSelect;
     wire [3:0] Digit;

     //Keypad input
     keypad_input #(.DIGITS(4)) keypad_inst
     (
          .clk(Clock),
          .reset(Reset),
          .row(row),
          .col(col),
          .out(KeypadInput),
          .value(value),
          .trig(trig)
     );

     //Operand and result registers
     CalculatorRegisters registers
     (
          Clock, Reset,
          Key2, Key3, Key4,
          trig, KeypadInput, Result,
          A, B, R, Display
     );

     //Floating point addition
     floating_point_adder adder (A, B, Result);

     //Clock ladder
     ClockLadder ladder (Clock, Reset, Q);

     //Display controller
     Controller controller (Q[17], Reset, DigitSelect, CAT);

     //Select hexadecimal digit
     Four2OneMUX display_mux
     (
          DigitSelect[0],
          DigitSelect[1],
          Display[3:0],
          Display[7:4],
          Display[11:8],
          Display[15:12],
          Digit
     );

     //Seven segment decoder
     HEXdecoder display_decoder
     (
          Digit[3], Digit[2], Digit[1], Digit[0],
          SEG[0], SEG[1], SEG[2], SEG[3],
          SEG[4], SEG[5], SEG[6]
     );

endmodule