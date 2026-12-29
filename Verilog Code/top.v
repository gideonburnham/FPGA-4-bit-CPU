module top (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] sw,
    output wire [6:0] hex0,
    output wire [3:0] state_out,
    output wire [3:0] rout_out
);

    wire [1:0] bus_sel;
    wire       en_r1;
    wire       en_r2;
    wire       en_rout;
    wire [1:0] alu_op;

    wire [3:0] state_w;
    wire [3:0] bus_w;
    wire [3:0] r1_q;
    wire [3:0] r2_q;
    wire [3:0] rout_q;
    wire [3:0] alu_y;
    wire [4:0] alu_sum5;

    assign state_out = state_w;
    assign rout_out  = rout_q;

    control_unit u_fsm (
        .clk     (clk),
        .rst     (rst),
        .state   (state_w),
        .bus_sel (bus_sel),
        .en_r1   (en_r1),
        .en_r2   (en_r2),
        .en_rout (en_rout),
        .alu_op  (alu_op)
    );

    bus u_bus (
        .bus_sel      (bus_sel),
        .ext_switches (sw),
        .rout_in      (rout_q),
        .bus_out      (bus_w)
    );

    register u_r1 (
        .clk   (clk),
        .rst   (rst),
        .en    (en_r1),
        .d_in  (bus_w),
        .q_out (r1_q)
    );

    register u_r2 (
        .clk   (clk),
        .rst   (rst),
        .en    (en_r2),
        .d_in  (bus_w),
        .q_out (r2_q)
    );

    register u_rout (
        .clk   (clk),
        .rst   (rst),
        .en    (en_rout),
        .d_in  (alu_y),
        .q_out (rout_q)
    );

    alu u_alu (
        .a          (r1_q),
        .b          (r2_q),
        .alu_op     (alu_op),
        .y_out      (alu_y),
        .add_sum_5b (alu_sum5)
    );

    hex7seg_af u_hex0 (
        .hex (rout_q),
        .seg (hex0)
    );

endmodule