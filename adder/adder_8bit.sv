`timescale 1ns/1ps
`include "full_adder.sv"

module adder_8bit #(parameter WIDTH = 8) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum,
    output cout,
    output v

);
    wire [WIDTH:0] carry;
    assign carry[0] = 1'b0;

    genvar i;
    generate
        for(i=0; i<WIDTH; i++) begin : gen
            full_adder fa(
                .a(a[i]),
                .b(b[i]),
                .cin(carry[i]),
                .sum(sum[i]),
                .cout(carry[i+1])
            );
        end
        
    endgenerate

    assign cout = carry[WIDTH];
    assign v = carry[WIDTH-1] ^ carry[WIDTH];
endmodule
