module Controller
(
    input  logic MuxRate,
    input  logic Reset,
    output logic [1:0] SEL,
    output logic [3:0] CAT
);

    logic [1:0] state;

    //2-bit counter:
    NbitBinCount #(.N(2)) controller_counter
    (
        .COUNT(MuxRate),
        .CLEAR(Reset),
        .y(state)
    );


    //State controls both the MUX selection and the physical display selection.
    always_comb
    begin
		  SEL = state;
        case (state)
            2'b00: CAT = 4'b0001; // HEX0 - display 0
            2'b01: CAT = 4'b0010; // HEX1 - display 1
            2'b10: CAT = 4'b0100; // HEX2 - display 2
            2'b11: CAT = 4'b1000; // HEX3 - display 3
            default: CAT = 4'b0000;
        endcase
     end
endmodule