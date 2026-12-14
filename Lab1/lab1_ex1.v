// 1. Dataflow model
module allgate_DF (
    input  wire a, b,
    output wire yand, yor, ynot, ynand, ynor, yxor, yxnor
);
    assign yand  = a & b;
    assign yor   = a | b;
    assign ynot  = ~a;
    assign ynand = ~(a & b);
    assign ynor  = ~(a | b);
    assign yxor  = a ^ b;
    assign yxnor = ~(a ^ b);
endmodule

// 2. Behavioral model
module allgate_BH (
    input  wire a, b,
    output reg  yand, yor, ynot, ynand, ynor, yxor, yxnor
);
    always @(*) begin
        yand  = a & b;
        yor   = a | b;
        ynot  = ~a;
        ynand = ~(a & b);
        ynor  = ~(a | b);
        yxor  = a ^ b;
        yxnor = ~(a ^ b);
    end
endmodule

// 3. Gate-level (Structural) model
module allgate_GL (
    input  wire a, b,
    output wire yand, yor, ynot, ynand, ynor, yxor, yxnor
);
    and  G1(yand,  a, b);
    or   G2(yor,   a, b);
    not  G3(ynot,  a);
    nand G4(ynand, a, b);
    nor  G5(ynor,  a, b);
    xor  G6(yxor,  a, b);
    xnor G7(yxnor, a, b);
endmodule

// Top-level module cho DE2 Cyclone II (SW[2:1] -> LEDG[6:0], LEDR <= SW)
module lab1_ex1 (
    input  wire [17:0] SW,
    output wire [7:0]  LEDG,
    output wire [17:0] LEDR
);
    assign LEDR = SW;
    assign LEDG[7] = 1'b0;

    allgate_DF DUT (
        .a     (SW[1]),
        .b     (SW[2]),
        .yand  (LEDG[5]),
        .yor   (LEDG[4]),
        .ynot  (LEDG[3]),
        .ynand (LEDG[2]),
        .ynor  (LEDG[1]),
        .yxor  (LEDG[0]),
        .yxnor (LEDG[6])
    );
endmodule