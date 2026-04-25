module shift_left_right_testbench;

    reg [7:0] a;

    wire [7:0] sl_rez, sr_rez;

    shift_left_8bit  u1 (.a(a), .rez(sl_rez));
    shift_right_8bit u2 (.a(a), .rez(sr_rez));

    initial begin
        a = 8'b00000001;
        #10;
        $display("IN=%b  SHL=%b", a, sl_rez);
        $display("IN=%b  SHR=%b", a, sr_rez);

        a = 8'b10000000;
        #10;
        $display("IN=%b  SHL=%b", a, sl_rez);
        $display("IN=%b  SHR=%b", a, sr_rez);

        a = 8'b11111111;
        #10;
        $display("IN=%b  SHL=%b", a, sl_rez);
        $display("IN=%b  SHR=%b", a, sr_rez);

        a = 8'b00000000;
        #10;
        $display("IN=%b  SHL=%b", a, sl_rez);
        $display("IN=%b  SHR=%b", a, sr_rez);

        #10;
        $finish;
    end

endmodule