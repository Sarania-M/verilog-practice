//This flip flop works on the negative edge of clock

module D_FF(clk, reset, d, q);

    input clk, reset, d;
    output reg q;

    always @(posedge reset or negedge clk)
        if (reset)
            q <= 1'b0;
        else
            q <= d;

endmodule