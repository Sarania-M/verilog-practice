module adder_tb;

    reg [3:0] A, B;
    wire [4:0] SUM;

    adder DUT (
        .A(A),
        .B(B),
        .SUM(SUM)
    );

    initial begin
        $monitor("A = %b, B = %b, SUM = %b", A, B, SUM);

        A = 4'b0000; B = 4'b0000;
        #10;

        A = 4'b0011; B = 4'b0101;
        #10;

        A = 4'b0111; B = 4'b1001;
        #10;

        A = 4'b1111; B = 4'b1111;
        #10;

        A = 4'b1010; B = 4'b0011;
        #10;

        $finish;
    end

endmodule