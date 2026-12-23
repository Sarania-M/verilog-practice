module D_FF_tb;

    reg clk, reset, d;
    wire q;

    D_FF DUT (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | clk=%b | reset=%b | d=%b | q=%b", 
                  $time, clk, reset, d, q);

        reset = 1;
        d = 0;
        #10;

        reset = 0;
        d = 1;
        #10;

        d = 0;
        #10;

        d = 1;
        #10;

        reset = 1;
        #10;

        reset = 0;
        d = 0;
        #10;

        $finish;
    end

endmodule