module half_adder_dataflow (
    input  wire a, b,
    output wire s, Cout
);
    assign s    = a ^ b;
    assign Cout = a & b;
endmodule

module half_adder_behavior (
    input  wire a, b,
    output reg  sum, carry
);
    always @(a or b) begin
        sum   <= a ^ b;
        carry <= a & b;
    end
endmodule

module half_adder_structural (
    input  wire a, b,
    output wire s, Cout
);
    xor G1(s, a, b);
    and G2(Cout, a, b);
endmodule

module lab1_ex2 (
    input  wire [17:0] SW,
    output wire [7:0]  LEDG,
    output wire [17:0] LEDR
);
    assign LEDR = SW;
    assign LEDG[7:2] = 6'b0;

    half_adder_dataflow DUT (
        .a    (SW[0]),
        .b    (SW[1]),
        .s    (LEDG[0]),
        .Cout (LEDG[1])
    );
endmodule