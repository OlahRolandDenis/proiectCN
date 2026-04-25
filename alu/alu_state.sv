`timescale 1ns/1ps
module alu_state (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [3:0]  sel,
    input  logic        done_in,
    output logic        load_op,
    output logic        load_a,
    output logic        load_b,
    output logic        out_en,
    output logic        exec_start  // ← puls 1 ciclu la intrarea in EXEC
);
    typedef enum logic [2:0] { L_OP=0, L_A=1, L_B=2, EXEC=3, OUT=4 } state_t;
    state_t state;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) state <= L_OP;
        else case (state)
            L_OP:  state <= L_A;
            L_A:   state <= (sel > 4'b0110) ? EXEC : L_B;
            L_B:   state <= EXEC;
            EXEC:  state <= done_in ? OUT : EXEC;
            OUT:   state <= L_OP;
            default: state <= L_OP;
        endcase
    end

    assign load_op    = (state == L_OP);
    assign load_a     = (state == L_A);
    assign load_b     = (state == L_B);
    assign out_en     = (state == OUT);
    // exec_start = 1 doar in primul ciclu de EXEC
    // adica exact cand starea TOCMAI a intrat in EXEC
    assign exec_start = (state == L_B) || ((state == L_A) && (sel > 4'b0110));
endmodule