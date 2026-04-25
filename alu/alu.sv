`include "adder_8bit.sv"
`include "sub_8bit.sv"
`include "or_op.sv"
`include "and_op.sv"
`include "xor_op.sv"
`include "shift_left_8bit.sv"
`include "shift_right_8bit.sv"
`include "booth.sv"
`include "div_restoring_top.sv"
`include "div_control.sv"
`include "div_datapath.sv"
`include "alu_cu.sv"
`include "alu_state.sv"
`include "alu_mux.sv"
`include "alu_done_mux.sv"
`include "alu_flags.sv"
`include "register_8bit.sv"
`include "register_4bit.sv"

`timescale 1ns/1ps
module alu (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [7:0]  inbus,
    output logic [7:0]  outbus,
    output logic        z, n, v,
    output logic        done
);
    wire [3:0] sel;
    wire op_mul, op_div, load_op, load_a, load_b, out_en, exec_start;
    wire [7:0] r_add, r_sub, r_mul, r_div, r_and, r_or, r_xor, r_lsh, r_rsh;
    wire [7:0] w_rez_mux;
    wire w_z, w_n, w_v, v_add, v_sub, v_mul;
    wire done_mul, done_div, done_current;

    // Registre
    wire [3:0] reg_op;
    wire [7:0] reg_a, reg_b;

    register_4bit u_reg_op (.clk(clk), .rst_n(rst_n), .load(load_op), .din(inbus[3:0]), .dout(reg_op));
    register_8bit u_reg_a  (.clk(clk), .rst_n(rst_n), .load(load_a),  .din(inbus),      .dout(reg_a));
    register_8bit u_reg_b  (.clk(clk), .rst_n(rst_n), .load(load_b),  .din(inbus),      .dout(reg_b));

    // Control
    alu_cu    u_cu    (.reg_op(reg_op), .sel(sel), .op_mul(op_mul), .op_div(op_div));
    alu_state u_state (.clk(clk), .rst_n(rst_n), .sel(sel),
                       .done_in(done_current),
                       .load_op(load_op), .load_a(load_a),
                       .load_b(load_b), .out_en(out_en),
                       .exec_start(exec_start));

    // Operații
    adder_8bit      u_add (.a(reg_a), .b(reg_b), .sum(r_add), .v(v_add));
    sub_8bit        u_sub (.a(reg_a), .b(reg_b), .rez(r_sub), .v(v_sub));
    and_op          u_and (.a(reg_a), .b(reg_b), .rez(r_and));
    or_op           u_or  (.a(reg_a), .b(reg_b), .rez(r_or));
    xor_op          u_xor (.a(reg_a), .b(reg_b), .rez(r_xor));
    shift_left_8bit  u_lsh (.a(reg_a), .rez(r_lsh));
    shift_right_8bit u_rsh (.a(reg_a), .rez(r_rsh));

    booth u_mul (
        .clk(clk), .rst_n(rst_n), .enable(op_mul),
        .inbus(inbus), .outbus(r_mul), .done(done_mul)
    );

    wire [7:0] div_remainder;
    div_restoring_top u_div (
        .clk(clk),
        .rst_n(rst_n),
        .start(exec_start),   // ← puls 1 ciclu, nu op_div continuu
        .dividend(reg_a),
        .divisor(reg_b),
        .quotient(r_div),
        .remainder(div_remainder),
        .done(done_div)
    );

    // Mux + flags + done
    alu_mux u_mux (
        .add(r_add), .sub(r_sub), .mul(r_mul), .div(r_div),
        .andd(r_and), .orr(r_or), .xorr(r_xor),
        .lshift(r_lsh), .rshift(r_rsh),
        .sel(sel), .rez(w_rez_mux)
    );

    assign v_mul = r_mul[7] & ~(reg_a[7] ^ reg_b[7]);

    alu_flags u_flags (
        .rez(w_rez_mux), .sel(sel),
        .v_mul(v_mul), .v_add(v_add), .v_sub(v_sub),
        .z(w_z), .n(w_n), .v(w_v)
    );

    alu_done_mux u_done_mux (
        .done_mul(done_mul), .done_div(done_div),
        .sel(sel), .done_out(done_current)
    );

    assign done = done_current;

    // Ieșiri
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            outbus <= 8'h00;
            z <= 1'b0; n <= 1'b0; v <= 1'b0;
        end else if (out_en) begin
            outbus <= w_rez_mux;
            z <= w_z; n <= w_n; v <= w_v;
        end
    end

endmodule