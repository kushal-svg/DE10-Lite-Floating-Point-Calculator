module CalculatorRegisters (
     input Clock, Reset,
     input Key2, Key3, Key4,
     input trig,
     input [15:0] KeypadInput,
     input [15:0] Result,
     output logic [15:0] A, B, R,
     output [15:0] Display
);

     logic ShowResult;

     //Operand and result registers
     always_ff @(posedge Clock or negedge Reset)
     begin
          if (!Reset)
          begin
               A <= 16'b0;
               B <= 16'b0;
               R <= 16'b0;
               ShowResult <= 1'b0;
          end
          else
          begin
               //Store operand A
               if (!Key2)
               begin
                    A <= KeypadInput;
                    ShowResult <= 1'b0;
               end

               //Store operand B
               else if (!Key3)
               begin
                    B <= KeypadInput;
                    ShowResult <= 1'b0;
               end

               //Store and display result
               else if (!Key4)
               begin
                    R <= Result;
                    ShowResult <= 1'b1;
               end

               //Display keypad input
               else if (trig)
                    ShowResult <= 1'b0;
          end
     end

     //Select input or result for display
     assign Display = ShowResult ? R : KeypadInput;

endmodule