`timescale 1ns/1ps

module full_adder (
  input a,
  input b,
  input cin,
  output cout,
  output sum
  
);
  
  assign sum = a ^ b ^ cin;
  assign cout = (a & b) | ( cin & a) | (cin & b);
  
endmodule