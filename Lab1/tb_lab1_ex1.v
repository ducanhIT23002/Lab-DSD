`timescale 1ns/1ps

module tb_lab1_ex1;
    reg  a, b;
    wire yand, yor, ynot, ynand, ynor, yxor, yxnor;

    allgate_DF uut (
        .a(a),
        .b(b),
        .yand(yand),
        .yor(yor),
        .ynot(ynot),
        .ynand(ynand),
        .ynor(ynor),
        .yxor(yxor),
        .yxnor(yxnor)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_lab1_ex1);

        {a, b} = 2'b00; #10;
        {a, b} = 2'b01; #10;
        {a, b} = 2'b10; #10;
        {a, b} = 2'b11; #10;

        $finish;
    end
endmodule