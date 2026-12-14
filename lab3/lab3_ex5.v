// ============================================================================
//  DSD Lab 3 - Experiment 5 : RAM - pattern recorder and player
// ============================================================================
module ram16x8 (input clk, input we, input [3:0] addr, input [7:0] din,
                output reg [7:0] dout);
  reg [7:0] mem [0:15];

  always @(posedge clk) begin
    if (we)
      mem[addr] <= din;
    dout <= mem[addr];
  end
endmodule

module recorder (input clk, input rst_n, input mode, input store, input clear,
                 input tick, output reg we, output reg [3:0] addr,
                 output reg [4:0] len, output [1:0] state);
  localparam REC = 2'd0, WRITE = 2'd1, PLAY = 2'd2;
  reg [1:0] st;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      st   <= REC;
      we   <= 1'b0;
      addr <= 4'd0;
      len  <= 5'd0;
    end else if (clear) begin
      st   <= REC;
      we   <= 1'b0;
      addr <= 4'd0;
      len  <= 5'd0;
    end else begin
      we <= 1'b0;
      case (st)
        REC: begin
          addr <= len[3:0];
          if (mode && (len != 5'd0)) begin
            st   <= PLAY;
            addr <= 4'd0;
          end else if (!mode && store && (len < 5'd16)) begin
            st   <= WRITE;
            we   <= 1'b1;
            addr <= len[3:0];
          end
        end

        WRITE: begin
          we <= 1'b0;
          if (len < 5'd16)
            len <= len + 5'd1;
          if (mode && ((len + 5'd1) != 5'd0)) begin
            st   <= PLAY;
            addr <= 4'd0;
          end else begin
            st   <= REC;
            addr <= (len + 5'd1 < 5'd16) ? (len[3:0] + 4'd1) : 4'd0;
          end
        end

        PLAY: begin
          if (!mode) begin
            st   <= REC;
            addr <= len[3:0];
          end else if (tick && (len != 5'd0)) begin
            if ({1'b0, addr} >= (len - 5'd1))
              addr <= 4'd0;
            else
              addr <= addr + 4'd1;
          end
        end

        default: begin
          st   <= REC;
          we   <= 1'b0;
          addr <= 4'd0;
          len  <= 5'd0;
        end
      endcase
    end
  end

  assign state = st;
endmodule

module lab3_ex5 #(parameter integer CLK_HZ = 50_000_000)
  (input CLOCK_50, input [3:0] KEY, input [17:0] SW,
   output [17:0] LEDR, output [8:0] LEDG,
   output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire clk = CLOCK_50, rst_n = KEY[3];
  wire tick, store, clear, h1, h0, we;
  wire [3:0] addr;
  wire [4:0] len;
  wire [1:0] st;
  wire [7:0] q;

  tick_gen #(.N(CLK_HZ / 2)) g2 (.clk(clk), .rst_n(rst_n), .tick(tick));
  key_pulse k1 (.clk(clk), .rst_n(rst_n), .key_n(KEY[1]), .pulse(store), .pressed(h1));
  key_pulse k0 (.clk(clk), .rst_n(rst_n), .key_n(KEY[0]), .pulse(clear), .pressed(h0));

  recorder u_ctl (.clk(clk), .rst_n(rst_n), .mode(SW[17]), .store(store), .clear(clear),
                  .tick(tick), .we(we), .addr(addr), .len(len), .state(st));
  ram16x8  u_ram (.clk(clk), .we(we), .addr(addr), .din(SW[7:0]), .dout(q));

  assign LEDR = {10'b0, (st == 2'd2) ? q : SW[7:0]};
  assign LEDG = {6'b0, len == 5'd16, st == 2'd2, st != 2'd2};
  hex7seg h_0 (.hex(q[3:0]),           .seg(HEX0));
  hex7seg h_1 (.hex(q[7:4]),           .seg(HEX1));
  hex7seg h_4 (.hex(addr),             .seg(HEX4));
  hex7seg h_5 (.hex(4'd0),             .seg(HEX5));
  hex7seg h_6 (.hex(len[3:0]),         .seg(HEX6));
  hex7seg h_7 (.hex({3'b0, len[4]}),   .seg(HEX7));
  assign HEX2 = 7'h7F, HEX3 = 7'h7F;
endmodule