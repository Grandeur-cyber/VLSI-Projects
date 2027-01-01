module ripple_carry_adder (
    input wire [3:0] A,
    input wire [3:0] B,
    input wire Cin,
    output wire [3:0] SUM,
    output wire Cout
);

    wire C1, C2, C3;

    // Bit 0 - Least Significant Bit
    full_adder FA0 (
        .A(A[0]),
        .B(B[0]),
        .Cin(Cin),
        .SUM(SUM[0]),
        .Cout(C1)
    );

    // Bit 1
    full_adder FA1 (
        .A(A[1]),
        .B(B[1]),
        .Cin(C1),
        .SUM(SUM[1]),
        .Cout(C2)
    );

    // Bit 2
    full_adder FA2 (
        .A(A[2]),
        .B(B[2]),
        .Cin(C2),
        .SUM(SUM[2]),
        .Cout(C3)
    );

    // Bit 3 - Most Significant Bit
    full_adder FA3 (
        .A(A[3]),
        .B(B[3]),
        .Cin(C3),
        .SUM(SUM[3]),
        .Cout(Cout)
    );

endmodule