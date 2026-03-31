module jkff(
    input J,
    input K,
    input clk,
    output Q,
    output notQb
);
    wire d;
    wire q_int;
    wire notQb_int;

    assign d = (J & notQb_int) | ((~K) & q_int);

    dff dff_jk(
        .D(d),
        .clk(clk),
        .Q(q_int),
        .notQb(notQb_int)
    );

    assign Q = q_int;
    assign notQb = notQb_int;
endmodule
