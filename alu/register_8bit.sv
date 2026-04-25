`timescale 1ns/1ps
module register_8bit (
    input  logic       clk,
    input  logic       rst_n,
    input  logic       load,
    input  logic [7:0] din,
    output logic [7:0] dout
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) dout <= 8'h00;
        else if (load) dout <= din;
    end
endmodule