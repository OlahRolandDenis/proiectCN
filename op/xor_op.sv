module xor_op (
  input [7:0] a,
  input [7:0] b,
  output [7:0] rez
);
  
  assign rez=a^b;
endmodule