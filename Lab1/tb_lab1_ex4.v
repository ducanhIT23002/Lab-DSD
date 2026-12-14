`timescale 1ns/1ps

module tb_lab1_ex4;
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;

    Four_bit_Adder_DF uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_lab1_ex4);

        A = 4'd0;  B = 4'd0;  Cin = 1'b0; #10;
        A = 4'd3;  B = 4'd4;  Cin = 1'b0; #10;
        A = 4'd7;  B = 4'd8;  Cin = 1'b0; #10;
        A = 4'd9;  B = 4'd6;  Cin = 1'b1; #10;
        A = 4'd15; B = 4'd15; Cin = 1'b1; #10;

        $finish;
    end
endmodule