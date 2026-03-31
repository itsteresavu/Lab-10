module tff(
    input T,
    input clk,
    output Q,
    output notQb
);
    wire d;
    wire q_int;
    wire notQb_int;

    assign d = T ? notQb_int : q_int;

    dff dff_t(
        .D(d),
        .clk(clk),
        .Q(q_int),
        .notQb(notQb_int)
    );

    assign Q = q_int;
    assign notQb = notQb_int;
endmodule
