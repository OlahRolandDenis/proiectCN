`timescale 1ns/1ps
module alu_cu (
    input  [3:0] reg_op,
    output [3:0] sel,
    output logic op_mul,
    output logic op_div
);
    assign sel    = reg_op;
    assign op_mul = (reg_op == 4'b0010);
    assign op_div = (reg_op == 4'b0011);
endmodule