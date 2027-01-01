`timescale 1ns/1ps

module ripple_carry_adder_tb;

    reg [3:0] A;
    reg [3:0] B;
    reg Cin;

    wire [3:0] SUM;
    wire Cout;

    ripple_carry_adder DUT (
        .A(A),
        .B(B),
        .Cin(Cin),
        .SUM(SUM),
        .Cout(Cout)
    );

    initial begin

        $dumpfile("simulation/ripple_carry_adder.vcd");
        $dumpvars(0, ripple_carry_adder_tb);

        $display(" A    B   Cin | Cout SUM");
        $monitor("%b  %b   %b  |  %b    %b",
                 A, B, Cin, Cout, SUM);

        A = 4'b0000; B = 4'b0000; Cin = 0; #10;
        A = 4'b0011; B = 4'b0010; Cin = 0; #10;
        A = 4'b0101; B = 4'b0011; Cin = 0; #10;
        A = 4'b1111; B = 4'b0001; Cin = 0; #10;
        A = 4'b1111; B = 4'b1111; Cin = 0; #10;
        A = 4'b1010; B = 4'b0101; Cin = 1; #10;
        A = 4'b1111; B = 4'b1111; Cin = 1; #10;

        $finish;

    end

endmodule