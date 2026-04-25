`timescale 1ns/1ps

module alu_flags (
    input [7:0] rez,
    input [3:0] sel,
    input v_mul,
    input v_add,
    input v_sub,
    output z,
    output n,
    output reg v
);

    assign z = (rez == 8'b0);
    assign n = rez[7];

   always @(*) begin
        case (sel) 
            4'b0000: v = v_add; 
            4'b0001: v = v_sub; 
            4'b0010: v = v_mul;
            default: v = 1'b0;
        endcase       
   end

endmodule