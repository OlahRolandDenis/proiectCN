`timescale 1ns/1ps
module register_4bit (
    input  logic       clk,
    input  logic       rst_n,
    input  logic       load,
    input  logic [3:0] din,
    output logic [3:0] dout
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) dout <= 4'b1111;
        else if (load) dout <= din;
    end
endmodule