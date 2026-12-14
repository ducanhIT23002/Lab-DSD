module four_bit_adder_STRU (
    input  wire       cin,
    input  wire [3:0] a, b,
    output wire [3:0] s,
    output wire       cout
);
    wire [2:0] w_carry;
    full_adder_STRU C1 (.A(a[0]), .B(b[0]), .Cin(cin),        .Sum(s[0]), .Carry(w_carry[0]));
    full_adder_STRU C2 (.A(a[1]), .B(b[1]), .Cin(w_carry[0]), .Sum(s[1]), .Carry(w_carry[1]));
    full_adder_STRU C3 (.A(a[2]), .B(b[2]), .Cin(w_carry[1]), .Sum(s[2]), .Carry(w_carry[2]));
    full_adder_STRU C4 (.A(a[3]), .B(b[3]), .Cin(w_carry[2]), .Sum(s[3]), .Carry(cout));
endmodule

module Four_bit_Adder_DF (
    input  wire [3:0] A, B,
    input  wire       Cin,
    output wire [3:0] Sum,
    output wire       Cout
);
    wire [4:0] temp;
    assign temp = A + B + Cin;
    assign Sum  = temp[3:0];
    assign Cout = temp[4];
endmodule