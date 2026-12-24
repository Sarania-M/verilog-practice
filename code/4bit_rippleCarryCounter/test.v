module counter_tb;

    reg clk, reset;
    wire q0, q1, q2, q3;

    counter DUT (
        .clk(clk),
        .reset(reset),
        .q0(q0),
        .q1(q1),
        .q2(q2),
        .q3(q3)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | Reset=%b | Clock=%b | Count=%b%b%b%b",
                  $time, reset, clk, q3, q2, q1, q0);

        reset = 1;
        #10;

        reset = 0;
        #170;

        reset = 1;
        #10;

        reset = 0;
        #50;

        $finish;
    end

endmodule