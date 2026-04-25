`timescale 1ns/1ps
module div_restoring_top (
    input clk,
    input rst_n,
    input start,
    input signed [7:0] dividend,
    input signed [7:0] divisor,
    output signed [7:0] quotient,
    output signed [7:0] remainder,
    output done
);
    wire sign_dividend = dividend[7];
    wire sign_divisor  = divisor[7];
    wire sign_Q = sign_dividend ^ sign_divisor;
    wire sign_R = sign_dividend;

    wire [7:0] abs_dividend = sign_dividend ? (~dividend + 1) : dividend;
    wire [7:0] abs_divisor  = sign_divisor  ? (~divisor  + 1) : divisor;

    wire load, shift, sub, restore, set_q_bit;
    wire [8:0] A;
    wire [7:0] Q;

    div_datapath dp (
        .clk(clk), .rst_n(rst_n),
        .load(load), .shift(shift), .sub(sub),
        .restore(restore), .set_q_bit(set_q_bit),
        .dividend(abs_dividend), .divisor(abs_divisor),
        .A(A), .Q(Q)
    );

    div_control ctrl (
        .clk(clk), .rst_n(rst_n),
        .start(start), .neg(A[8]),
        .load(load), .shift(shift), .sub(sub),
        .restore(restore), .set_q_bit(set_q_bit),
        .done(done)
    );

    wire signed [7:0] Q_signed = sign_Q ? (~Q + 1)      : Q;
    wire signed [7:0] R_signed = sign_R ? (~A[7:0] + 1) : A[7:0];

    assign quotient  = Q_signed;
    assign remainder = R_signed;
endmodule