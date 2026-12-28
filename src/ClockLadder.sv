module ClockLadder
(
    input  logic Clock,
    input  logic Reset,
    output logic [31:0] Q
);

    // 32-bit clock ladder
    NbitBinCount #(.N(32)) ladder_counter
    (
        .COUNT(Clock),
        .CLEAR(Reset),
        .y(Q)
    );

endmodule