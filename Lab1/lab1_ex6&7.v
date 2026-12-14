module mux41_structural (
    input  wire i0, i1, i2, i3, s0, s1,
    output wire y
);
    wire n_s0, n_s1, a0, a1, a2, a3;
    not G0(n_s0, s0);
    not G1(n_s1, s1);
    and G2(a0, i0, n_s0, n_s1);
    and G3(a1, i1, n_s1, s0);
    and G4(a2, i2, s1, n_s0);
    and G5(a3, i3, s1, s0);
    or  G6(y, a0, a1, a2, a3);
endmodule

module mux41_df (
    input  wire i0, i1, i2, i3, s0, s1,
    output wire y
);
    assign y = (i0 & (~s1) & (~s0)) |
               (i1 & (~s1) & s0)    |
               (i2 & s1 & (~s0))    |
               (i3 & s1 & s0);
endmodule

module mux41beh_v2 (
    input  wire [3:0] in,
    input  wire [1:0] s,
    output reg        y
);
    always @(in or s) begin
        case ({s[1], s[0]})
            2'b00: y = in[0];
            2'b01: y = in[1];
            2'b10: y = in[2];
            2'b11: y = in[3];
        endcase
    end
endmodule

// Bài 7: 16:1 MUX dùng 5 kh?i 4:1 MUX (s[1:0] ch?n kênh trong t?ng nhóm 4, s[3:2] ch?n 1 trong 4 nhóm)
module mux16to1_structural (
    input  wire [15:0] D,
    input  wire [3:0]  S,
    output wire        Y
);
    wire [3:0] w;
    mux41_structural M0 (.i0(D[0]),  .i1(D[1]),  .i2(D[2]),  .i3(D[3]),  .s0(S[0]), .s1(S[1]), .y(w[0]));
    mux41_structural M1 (.i0(D[4]),  .i1(D[5]),  .i2(D[6]),  .i3(D[7]),  .s0(S[0]), .s1(S[1]), .y(w[1]));
    mux41_structural M2 (.i0(D[8]),  .i1(D[9]),  .i2(D[10]), .i3(D[11]), .s0(S[0]), .s1(S[1]), .y(w[2]));
    mux41_structural M3 (.i0(D[12]), .i1(D[13]), .i2(D[14]), .i3(D[15]), .s0(S[0]), .s1(S[1]), .y(w[3]));
    mux41_structural M4 (.i0(w[0]),  .i1(w[1]),  .i2(w[2]),  .i3(w[3]),  .s0(S[2]), .s1(S[3]), .y(Y));
endmodule