`timescale 1ns/1ps

module sub_8bit_tb;

    reg [7:0] a, b;
    wire [7:0] rez;
    wire bout, v;

 sub_8bit dut (
    .a(a),
    .b(b),
    .rez(rez),
    .bout(bout),
    .v(v)
  );

  initial begin
    a = 8'd24;
    b = 8'd17;
    #10;
    $display("a = %d, b = %d", a, b);
    $display("rez = %d", rez);
    $display("binary: %b - %b = %b", a, b, rez);
    $display("bout = %b, v = %b", bout, v);
    $finish;
  end

endmodule