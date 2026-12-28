module FloatingPointAdder_tb;

    logic [15:0] A, B;
    logic [15:0] R;

    floating_point_adder AdderInst
    (
        .A(A),
        .B(B),
        .R(R)
    );

    initial begin

        //Test 1: 3.75 + 5.125
        A = 16'h4380;
        B = 16'h4520;

        #10;

        if (R === 16'h4870)
            $display("Test 1 PASS: %h + %h = %h", A, B, R);
        else
            $error("Test 1 FAIL: %h + %h = %h, Expected = 4870", A, B, R);


        //Test 2: 9.5 + 0.5625
        A = 16'h48C0;
        B = 16'h3880;

        #10;

        if (R === 16'h4908)
            $display("Test 2 PASS: %h + %h = %h", A, B, R);
        else
            $error("Test 2 FAIL: %h + %h = %h, Expected = 4908", A, B, R);


        //Test 3: 6.25 + 3.375
        A = 16'h4640;
        B = 16'h42C0;

        #10;

        if (R === 16'h48D0)
            $display("Test 3 PASS: %h + %h = %h", A, B, R);
        else
            $error("Test 3 FAIL: %h + %h = %h, Expected = 48D0", A, B, R);


        //Test 4: 15.5 + 1.125
        A = 16'h4BC0;
        B = 16'h3C80;

        #10;

        if (R === 16'h4C28)
            $display("Test 4 PASS: %h + %h = %h", A, B, R);
        else
            $error("Test 4 FAIL: %h + %h = %h, Expected = 4C28", A, B, R);


        //Test 5: 7.75 + 2.35
        A = 16'h47C0;
        B = 16'h40B3;

        #10;

        if (R === 16'h490D)
            $display("Test 5 PASS: %h + %h = %h", A, B, R);
        else
            $error("Test 5 FAIL: %h + %h = %h, Expected = 490D", A, B, R);


        #10;
        $finish;

    end

endmodule