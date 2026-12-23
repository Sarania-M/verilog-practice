module T_FF_tb;

    reg clk, reset, t;
    wire q;

    T_FF DUT (
        .clk(clk),
        .reset(reset),
        .t(t),
        .q(q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | clk=%b | reset=%b | T=%b | Q=%b",
                  $time, clk, reset, t, q);

        reset = 1;
        t = 0;
        #10;

        reset = 0;
        t = 0;
        #20;

        t = 1;
        #30;

        t = 0;
        #20;

        t = 1;
        #40;

        reset = 1;
        #10;

        reset = 0;
        t = 1;
        #30;

        $finish;
    end

endmodule