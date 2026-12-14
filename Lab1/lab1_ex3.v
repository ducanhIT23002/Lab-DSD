module full_adder_DF (
    input  wire a, b, cin,
    output wire S, Cout
);
    assign S    = a ^ b ^ cin;
    assign Cout = (a & b) | (b & cin) | (a & cin);
endmodule

module full_adder_BH1 (
    input  wire A, B, Cin,
    output reg  S, Cout
);
    always @(A or B or Cin) begin
        case ({A, B, Cin})
            3'b000: begin S = 1'b0; Cout = 1'b0; end
            3'b001: begin S = 1'b1; Cout = 1'b0; end
            3'b010: begin S = 1'b1; Cout = 1'b0; end
            3'b011: begin S = 1'b0; Cout = 1'b1; end
            3'b100: begin S = 1'b1; Cout = 1'b0; end
            3'b101: begin S = 1'b0; Cout = 1'b1; end
            3'b110: begin S = 1'b0; Cout = 1'b1; end
            3'b111: begin S = 1'b1; Cout = 1'b1; end
        endcase
    end
endmodule

module full_adder_STRU (
    input  wire A, B, Cin,
    output wire Sum, Carry
);
    wire x, y, z;
    xor G1(x, A, B);
    xor G2(Sum, x, Cin);
    and G3(y, x, Cin);
    and G4(z, A, B);
    or  G5(Carry, y, z);
endmodule