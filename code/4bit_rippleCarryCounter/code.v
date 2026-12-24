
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
    output q;
    wire d1;

    assign d1 = t ^ q;

    D_FF dff0(clk, reset, d1,q );

endmodule

module counter(clk, reset, q0, q1, q2, q3);

    input clk, reset;
    output q0, q1, q2, q3;

    T_FF tff0(clk, reset, 1'b1, q0);//always toggling so 1 given to all the t flip flops
    T_FF tff1(q0, reset, 1'b1, q1);
    T_FF tff2(q1, reset, 1'b1, q2);
    T_FF tff3(q2, reset, 1'b1, q3);

endmodule

// Here, q0 is connected to the output port of the T flip-flop.

// The T flip-flop itself generates and drives the value of q0.

// Therefore, the counter module is simply receiving that value through a connection.

// Why not reg?
// We use reg when we assign a signal inside an always or initial block.

// In Verilog, an output port is a net (wire) by default unless declared otherwise.