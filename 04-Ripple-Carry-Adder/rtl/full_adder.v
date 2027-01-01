module full_adder (
    input wire A,
    input wire B,
    input wire Cin,
    output wire SUM,
    output wire Cout
);

    assign SUM = A ^ B ^ Cin;

    assign Cout = (A & B) |
                  (B & Cin) |
                  (A & Cin);

endmodule