`timescale 1ns/1ps

module alu_mux (
    input [7:0] add,
    input [7:0] sub,
    input [7:0] mul,
    input [7:0] div,
    input [7:0] andd,
    input [7:0] orr,
    input [7:0] xorr,
    input [7:0] lshift,
    input [7:0] rshift,
    input [3:0] sel,
    output reg [7:0] rez
);
    always @(*) begin
        case (sel)
            4'b0000: rez = add; 
            4'b0001: rez = sub; 
            4'b0010: rez = mul; 
            4'b0011: rez = div; 
            4'b0100: rez = andd; 
            4'b0101: rez = orr; 
            4'b0110: rez = xorr; 
            4'b0111: rez = lshift;
            4'b1000: rez = rshift;
            default: rez = 8'b0;
        endcase 
    end

endmodule