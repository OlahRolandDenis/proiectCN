`timescale 1ns/1ps

module div_signed_tb;

    reg clk;
    reg rst;
    reg start;

    reg signed [7:0] dividend;
    reg signed [7:0] divisor;

    wire signed [7:0] quotient;
    wire signed [7:0] remainder;
    wire done;

    div_restoring_top uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .dividend(dividend),
        .divisor(divisor),
        .quotient(quotient),
        .remainder(remainder),
        .done(done)
    );

    initial clk=0;
    always #5 clk=~clk;

    task test_case;
        input signed [7:0] a;
        input signed [7:0] b;
        begin
            dividend=a;
            divisor=b;
            start=1;
            #10 start=0;

            repeat(50) @(posedge clk);

          $display("%0d/%0d=%0d, rest=%0d", a, b, quotient, remainder);
        end
    endtask

    initial begin
        rst=1; start=0;
        #10;
        rst=0;

        test_case(20, 4);
        test_case(13, 3);

        test_case(-20, 4);
        test_case(-13, 3);

        test_case(20, -4);
        test_case(13, -3);

        test_case(-20, -4);
        test_case(-13, -3);

        test_case(0, 5);
        test_case(5, 1);

        test_case(10, 0);

        #20;
        $finish;
    end

endmodule