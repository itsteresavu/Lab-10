module dff(
    input D,
    input clk,
    output reg Q,
    output notQb
);
    initial begin
        Q = 1'b0;
    end

    always @(posedge clk) begin
        Q <= D;
    end

    assign notQb = ~Q;
endmodule
