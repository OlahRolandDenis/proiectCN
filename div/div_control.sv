`timescale 1ns/1ps
module div_control (
    input clk,
    input rst_n,
    input start,
    input neg,
    output reg load,
    output reg shift,
    output reg sub,
    output reg restore,
    output reg set_q_bit,
    output reg done
);

reg [3:0] state;
reg [3:0] count;

localparam IDLE         = 4'd0;
localparam LOAD         = 4'd1;
localparam SHIFT        = 4'd2;
localparam SUB          = 4'd3;
localparam CHECK        = 4'd4;
localparam RESTORE      = 4'd5;
localparam SETQ         = 4'd6;
localparam DONE         = 4'd7;
localparam SETQ_DONE    = 4'd8;
localparam RESTORE_DONE = 4'd9;

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        state <= IDLE;
        count <= 0;
    end else begin
        case(state)
            IDLE:         state <= start ? LOAD : IDLE;
            LOAD:         begin state <= SHIFT; count <= 0; end
            SHIFT:        state <= SUB;
            SUB:          state <= CHECK;
            CHECK: begin
                if(neg) begin
                    if(count == 7) state <= RESTORE_DONE;
                    else begin count <= count + 1; state <= RESTORE; end
                end else begin
                    if(count == 7) state <= SETQ_DONE;
                    else begin count <= count + 1; state <= SETQ; end
                end
            end
            RESTORE:      state <= SHIFT;
            SETQ:         state <= SHIFT;
            SETQ_DONE:    state <= DONE;
            RESTORE_DONE: state <= DONE;
            DONE:         state <= IDLE;
            default:      state <= IDLE;
        endcase
    end
end

always @(*) begin
    load=0; shift=0; sub=0; restore=0; set_q_bit=0; done=0;
    case(state)
        LOAD:         load      = 1;
        SHIFT:        shift     = 1;
        SUB:          sub       = 1;
        RESTORE:      restore   = 1;
        RESTORE_DONE: restore   = 1;
        SETQ:         set_q_bit = 1;
        SETQ_DONE:    set_q_bit = 1;
        DONE:         done      = 1;
    endcase
end

endmodule