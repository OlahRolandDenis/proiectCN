`timescale 1ns/1ps
module shift_left_8bit (
    input  [7:0] a,
    output [7:0] rez
);

    assign rez[0] = 1'b0;
    assign rez[1] = a[0];
    assign rez[2] = a[1];
    assign rez[3] = a[2];
    assign rez[4] = a[3];
    assign rez[5] = a[4];
    assign rez[6] = a[5];
    assign rez[7] = a[6];

endmodule