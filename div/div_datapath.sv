`timescale 1ns/1ps
module div_datapath (
    input clk,
    input rst_n,
    input load,
    input shift,
    input sub,
    input restore,
    input set_q_bit,
    input [7:0] dividend,
    input [7:0] divisor,
    output reg [8:0] A,
    output reg [7:0] Q
);
    wire [8:0] sub_res;
    wire bout, v;
    wire [8:0] add_res;
    wire cout, av;

    wire [8:0] M_ext = {1'b0, divisor};

    sub_8bit #(.WIDTH(9)) sub_9 (
        .a(A), .b(M_ext), .rez(sub_res), .bout(bout), .v(v)
    );

    adder_8bit #(.WIDTH(9)) add_9 (
        .a(A), .b(M_ext), .sum(add_res), .cout(cout), .v(av)
    );

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            A <= 9'b0;
            Q <= 8'b0;
        end else begin
            if(load)        begin A <= 9'b0; Q <= dividend; end
            else if(sub)          A <= sub_res;
            else if(restore) begin A <= add_res; Q[0] <= 1'b0; end
            else if(set_q_bit)    Q[0] <= 1'b1;
            else if(shift)        {A, Q} <= {A[7:0], Q, 1'b0};
        end
    end
endmodule