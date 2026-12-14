`timescale 1ns/1ps

module tb_lab1_ex2;
    reg  a, b;
    wire s, Cout;

    half_adder_dataflow uut (
        .a(a),
        .b(b),
        .s(s),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_lab1_ex2);

        {a, b} = 2'b00; #10;
        {a, b} = 2'b01; #10;
        {a, b} = 2'b10; #10;
        {a, b} = 2'b11; #10;

        $finish;
    end
endmodule