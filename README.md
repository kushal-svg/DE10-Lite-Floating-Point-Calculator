# 16-bit floating-point calculator

[Try the interactive calculator](https://kushal-svg.github.io/#calculator) · [Read the adder](src/floating_point_adder.sv) · [Run the testbench](tb/FloatingPointAdder_tb.sv)

I built this SystemVerilog calculator for a digital logic class at UT Arlington. I wanted to see how a circuit adds two numbers when their binary points do not line up. A 4 × 4 keypad supplies two hexadecimal inputs. The FPGA aligns the numbers, adds them and shows the result on four seven-segment digits.

## Follow one addition

Enter **4380** and **4520** in the [browser model](https://kushal-svg.github.io/#calculator). These are the half-precision representations of **3.75** and **5.125**.

| Stage | What happens in hardware |
| --- | --- |
| Compare | The unbiased exponents are 1 and 2, so the first input needs a one-bit shift. |
| Align | A barrel shifter changes `1.111 × 2¹` to `0.1111 × 2²`. The other input stays at `1.01001 × 2²`. |
| Add | The 11-bit adder produces `10.00111 × 2²`. The extra leading bit sets the carry. |
| Normalize | Shift once and increment the exponent to get `1.000111 × 2³`. The display reads **4870**, or **8.875**. |

![Quartus RTL view showing the exponent comparison, barrel shifter, adder and normalizer](AdderRTL.png)

## Build and run

**Simulation** — From the repository root, run these commands in a Questa command shell with a fresh work library.

```sh
vlib work
vlog -sv src/*.sv tb/FloatingPointAdder_tb.sv
vsim -c work.FloatingPointAdder_tb -do "run -all; quit -f"
```

The testbench checks the arithmetic core against expected hexadecimal sums. For example, `48C0 + 3880` tests a four-bit exponent difference. In `47C0 + 40B3`, the second operand represents 2.349609375 and the normalizer rounds the result to `490D`. The original class simulation used Questa. The testbench does not exercise keypad timing or display scanning.

**Hardware** — Open [floating_point_adder.qpf](Quartus/floating_point_adder.qpf) in Quartus Prime Lite 25.1 or, from the `Quartus/` directory, run `quartus_sh --flow compile floating_point_adder`. The top level is [FloatingPointCalculator](src/FloatingPointCalculator.sv). Check the [pin assignments](Quartus/floating_point_adder.qsf) against your keypad and display wiring before programming a board.

1. Assert the active-low reset, then release it.
2. Enter four hex digits and press Key2 to store A.
3. Enter four more digits and press Key3 to store B.
4. Press Key4 to latch and display the sum.

## Source guide

Each hardware module has its own file in [src](src). Start with [FloatingPointCalculator.sv](src/FloatingPointCalculator.sv) to see how the pieces connect.

| Part | Where to look |
| --- | --- |
| Keypad | [Input](src/keypad_input.sv), [scanner state machine](src/keypad_fsm.sv) and [key decoder](src/keypad_decoder.sv) |
| Storage | [Operand and result registers](src/CalculatorRegisters.sv) |
| Alignment | [Exponent difference](src/ModularExponentSubtractor.sv) and [barrel shifter](src/MantissaRightShifter.sv) |
| Addition | [11-bit adder](src/CLAParameter.sv), [exponent incrementer](src/ControlledexponentIncrementor.sv) and [normalizer](src/MantissaNormalizer.sv) |
| Display | [Digit controller](src/Controller.sv) and [seven-segment decoder](src/HEXdecoder.sv) |

## Hardware footprint and limits

The complete design fit the Intel MAX 10 **10M50DAF484C7G** on the DE10-Lite with **297 of 49,760 logic elements (0.60%)**, **121 registers** and **24 pins**. Quartus reported a missing SDC file and unmet timing requirements. These numbers describe resource use only. Timing closure remains unverified.

The adder handles positive, normalized inputs with a representable result. It assumes an implicit leading one, drops bits shifted out during alignment and uses simplified rounding after a carry. It omits signed arithmetic, zero and subnormal handling, special values, overflow handling and full IEEE 754 rounding.
