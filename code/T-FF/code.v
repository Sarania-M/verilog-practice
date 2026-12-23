
module D_FF(clk, reset, d, q);

    input clk, reset, d;
    output reg q;

    always @(posedge reset or negedge clk)
        if (reset)
            q <= 1'b0;
        else
            q <= d;

endmodule

module T_FF(clk, reset, t, q);
    input clk, reset, t;
    output reg q;
    wire d1;

    assign d1 = t ^ q;

    D_FF dff0(clk, reset, d1,q );

endmodule