module alu_done_mux (
    input done_mul,
    input done_div,
    input [3:0] sel,
    output reg done_out
);
    always @(*) begin
        case (sel)
            4'b0010:    done_out = done_mul;
            4'b0011:    done_out = done_div;
            default: done_out = 1'b1;
        endcase
    end
endmodule