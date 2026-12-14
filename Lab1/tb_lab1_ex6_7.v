`timescale 1ns/1ps

module tb_lab1_ex6_7;
    // Tin hieu cho 4:1 MUX
    reg        i0, i1, i2, i3, s0, s1;
    wire       y4;

    // Tin hieu cho 16:1 MUX
    reg  [15:0] D;
    reg  [3:0]  S;
    wire        Y16;

    mux41_structural uut4 (
        .i0(i0), .i1(i1), .i2(i2), .i3(i3),
        .s0(s0), .s1(s1), .y(y4)
    );

    mux16to1_structural uut16 (
        .D(D),
        .S(S),
        .Y(Y16)
    );

    integer k;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_lab1_ex6_7);

        // Test 4:1 MUX
        i0 = 1'b0; i1 = 1'b1; i2 = 1'b0; i3 = 1'b1;
        {s1, s0} = 2'b00; #10;
        {s1, s0} = 2'b01; #10;
        {s1, s0} = 2'b10; #10;
        {s1, s0} = 2'b11; #10;

        // Test 16:1 MUX: bat tung bit D[k] = 1 va quet S = k tu 0..15
        for (k = 0; k < 16; k = k + 1) begin
            D = (16'h0001 << k);
            S = k[3:0];
            #10;
        end

        $finish;
    end
endmodule