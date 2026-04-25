module and_or_xor_testbench;

  reg [7:0] a, b;

  wire [7:0] and_res;
  wire [7:0] or_res;
  wire [7:0] xor_res;

  and_op u1 (.a(a), .b(b), .rez(and_res));
  or_op  u2 (.a(a), .b(b), .rez(or_res));
  xor_op u3 (.a(a), .b(b), .rez(xor_res));

initial begin
    a = 8'b10101010;
    b = 8'b11001100;

    #10;
    $display("AND  = %b", and_res);
    $display("OR   = %b", or_res);
    $display("XOR  = %b", xor_res);

    #10;
    $finish;
end

endmodule