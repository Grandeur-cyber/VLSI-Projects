`timescale 1ns/1ps

module half_adder_tb;

    reg A, B;
    wire SUM, CARRY;

    // Instantiate Half Adder
    half_adder uut (
        .A(A),
        .B(B),
        .SUM(SUM),
        .CARRY(CARRY)
    );

    initial begin

        // Generate waveform
        $dumpfile("simulation/half_adder.vcd");
        $dumpvars(0, half_adder_tb);

        // Display results
        $display("A B | SUM CARRY");
        $monitor("%b %b |  %b    %b",
                 A, B, SUM, CARRY);

        A = 0; B = 0;
        #10;

        A = 0; B = 1;
        #10;

        A = 1; B = 0;
        #10;

        A = 1; B = 1;
        #10;

        $finish;
    end

endmodule
