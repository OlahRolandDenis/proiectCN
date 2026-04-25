`timescale 1ns/1ps
module alu_tb;
    logic clk, rst_n;
    logic [7:0] inbus;
    logic [7:0] outbus;
    logic z, n, v, done;

    alu dut (.*);
    always #5 clk = ~clk;

    initial begin
        clk   = 0;
        rst_n = 0;
        inbus = 4'b0000;   // opcode ADD preincărcat

        #20 rst_n = 1;

        // ADD 10 + 20  (opcode 4'b0000 deja pe inbus)
        #10 inbus = 10;    // A
        #10 inbus = 20;    // B
        #10;               // EXEC
        #10;               // OUT
        #10; #1;
        if (outbus == 8'd30) $display("ADD 10+20 = %0d OK", $signed(outbus));
        else                 $display("ADD 10+20 = %0d FAIL (exp 30)", $signed(outbus));

        // SUB 50 - 30
        inbus = 4'b0001;   // opcode SUB
        #10 inbus = 50;
        #10 inbus = 30;
        #10;
        #10;
        #10; #1;
        if (outbus == 8'd20) $display("SUB 50-30 = %0d OK", $signed(outbus));
        else                 $display("SUB 50-30 = %0d FAIL (exp 20)", $signed(outbus));

        // AND F0 & AA
        inbus = 4'b0100;   // opcode AND
        #10 inbus = 8'hF0;
        #10 inbus = 8'hAA;
        #10;
        #10;
        #10; #1;
        if (outbus == 8'hA0) $display("AND F0&AA = %0h OK", outbus);
        else                 $display("AND F0&AA = %0h FAIL (exp A0)", outbus);

        // LSHIFT 5  (doar A, fara B)
        inbus = 4'b0111;   // opcode SHIFT LEFT
        #10 inbus = 5;     // A
        #10;               // EXEC
        #10;               // OUT
        #10; #1;
        if (outbus == 8'd10) $display("LSHIFT 5  = %0d OK", $signed(outbus));
        else                 $display("LSHIFT 5  = %0d FAIL (exp 10)", $signed(outbus));

        inbus = 4'b0011;
        #10 inbus = 20;
        #10 inbus = 4;
        repeat(40) #10;
        #1;
        if (outbus == 8'd5) $display("DIV 20/4  = %0d OK", $signed(outbus));
        else                $display("DIV 20/4  = %0d FAIL (exp 5)", $signed(outbus));

        #20 $finish;
    end
endmodule