`timescale 1ns/1ps

module shift_right_8bit (
    input  [7:0] a,
    output [7:0] rez
);
    assign rez = {1'b0, a[7:1]};
endmodule