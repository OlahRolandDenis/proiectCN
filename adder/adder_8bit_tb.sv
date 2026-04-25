`timescale 1ns/1ps

module adder_8bit_tb;

  reg [7:0] a, b;
  wire [7:0] sum;
  wire cout, v;

 adder_8bit dut (
    .a(a),
    .b(b),
    .sum(sum),
    .cout(cout),
    .v(v)
  );

  initial begin
    a = 8'd24;
    b = 8'd17;
    #10;
    $display("a = %d, b = %d", a, b);
    $display("sum = %d", sum);
    $display("binary: %b + %b = %b", a, b, sum);
    $display("cout = %b, v = %b", cout, v);
    $finish;
  end

endmodule