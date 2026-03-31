module top(
    input [3:0] sw,
    input btnC,
    output [5:0] led
);
    wire d_q;
    wire d_notQb;
    wire jk_q;
    wire jk_notQb;
    wire t_q;
    wire t_notQb;

    dff dff0(
        .D(sw[0]),
        .clk(btnC),
        .Q(d_q),
        .notQb(d_notQb)
    );

    jkff jkff0(
        .J(sw[1]),
        .K(sw[2]),
        .clk(btnC),
        .Q(jk_q),
        .notQb(jk_notQb)
    );

    tff tff0(
        .T(sw[3]),
        .clk(btnC),
        .Q(t_q),
        .notQb(t_notQb)
    );

    assign led[0] = d_q;
    assign led[1] = d_notQb;
    assign led[2] = jk_q;
    assign led[3] = jk_notQb;
    assign led[4] = t_q;
    assign led[5] = t_notQb;
endmodule
