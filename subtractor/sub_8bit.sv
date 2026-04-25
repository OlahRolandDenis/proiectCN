`timescale 1ns/1ps
`include "full_adder.sv"

module sub_8bit #( parameter WIDTH = 8) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] rez,
    output bout,
    output v

);
    wire [WIDTH:0] carry;
    assign carry[0] = 1'b1;

    wire [WIDTH-1:0] notb;
    assign notb = ~b;

    genvar i;
    generate
        for(i=0; i<WIDTH; i++) begin : gen
            full_adder fa(
                .a(a[i]),
                .b(notb[i]),
                .cin(carry[i]),
                .sum(rez[i]),
                .cout(carry[i+1])
            );
        end
        
    endgenerate

    assign bout = ~carry[WIDTH];
    assign v = carry[WIDTH-1] ^ carry[WIDTH];
endmodule
