`timescale 1ns/1ps

module tb_lab1_ex5;
    reg  i0, i1, sel;
    wire y;

    mux21_data_flow uut (
        .i0(i0),
        .i1(i1),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_lab1_ex5);

        // sel = 0 -> y theo i0
        sel = 1'b0; i0 = 1'b0; i1 = 1'b1; #10;
        sel = 1'b0; i0 = 1'b1; i1 = 1'b0; #10;

        // sel = 1 -> y theo i1
        sel = 1'b1; i0 = 1'b0; i1 = 1'b1; #10;
        sel = 1'b1; i0 = 1'b1; i1 = 1'b0; #10;

        $finish;
    end
endmodule