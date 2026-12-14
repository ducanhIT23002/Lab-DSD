module mux21_data_flow (
    input  wire i0, i1, sel,
    output wire y
);
    assign y = (i0 & (~sel)) | (i1 & sel);
endmodule

module mux21_Behavioural (
    input  wire i0, i1, sel,
    output reg  y
);
    always @(*) begin
        if (sel == 1'b0)
            y = i0;
        else
            y = i1;
    end
endmodule

module mux21_structural (
    input  wire i0, i1, sel,
    output wire y
);
    wire net1, net2, net3;
    not G1(net1, sel);
    and G2(net2, i1, sel);
    and G3(net3, i0, net1);
    or  G4(y, net3, net2);
endmodule