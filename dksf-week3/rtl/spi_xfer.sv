// -----------------------------------------------------------------------------
// A4 spi_xfer: SPI transfer controller: mode 0, 8 bits, most significant bit first.
// Spec (the full table is in README.md, A4):
//   IDLE  -> LEAD  when start_i = 1 (tx_i is loaded; start_i is ignored in every other state)
//   LEAD  -> HIGH  CS is low, SCLK low, MOSI shows bit 7. SCLK rises at this edge: MISO is sampled
//   HIGH  -> LOW   SCLK high. SCLK falls at this edge: the next bit moves onto MOSI (none after bit 8)
//   LOW   -> HIGH  SCLK low. SCLK rises at this edge: MISO is sampled ... or, after the 8th bit, LOW -> TRAIL
// Mode 0: data changes while SCLK falls, and is sampled while SCLK rises, half a period later.
//   TRAIL -> DONE  CS still low
//   DONE  -> IDLE  done_o = 1 for this one cycle, CS high
// Outputs come only from the state and the registers (a Moore machine). Synchronous reset.
// STARTER CODE: one TODO, and one hidden bug. Find the bug, log it in DEBUG.md, then fix it.
// -----------------------------------------------------------------------------
module spi_xfer (
  input  logic       clk,
  input  logic       rst_n,
  input  logic       start_i,
  input  logic [7:0] tx_i,
  input  logic       miso_i,
  output logic       busy_o,
  output logic       done_o,
  output logic [7:0] rx_o,
  output logic       sclk_o,
  output logic       mosi_o,
  output logic       cs_n_o
);
  typedef enum logic [2:0] { IDLE, LEAD, HIGH, LOW, TRAIL, DONE } state_e;
  state_e     state_q, state_d;
  logic [7:0] tx_q, rx_q;
  logic [2:0] cnt_q;

  always_comb begin
    state_d = state_q;
    unique case (state_q)
      IDLE:    if (start_i) state_d = LEAD;
      LEAD:    state_d = HIGH;
      HIGH:    state_d = LOW;
      LOW:     state_d = HIGH;
      TRAIL:   state_d = DONE;
      DONE:    state_d = IDLE;
      default: state_d = IDLE;
    endcase
  end

  always_ff @(posedge clk) begin
    if (!rst_n) begin
      state_q <= IDLE;
      tx_q    <= 8'd0;
      rx_q    <= 8'd0;
      cnt_q   <= 3'd0;
    end else begin
      state_q <= state_d;
      if (state_q == IDLE && start_i) begin
        tx_q  <= tx_i;
        rx_q  <= 8'd0;
        cnt_q <= 3'd0;
      end
      // TODO: at every edge where SCLK rises (the next state is HIGH), shift miso_i into rx_q,
      //       most significant bit first.
      if (state_q == HIGH && cnt_q != 3'd7) tx_q  <= {tx_q[6:0], 1'b0};   // SCLK falls: next MOSI bit
      if (state_q == LOW  && cnt_q != 3'd7) cnt_q <= cnt_q + 3'd1;         // one more bit done
    end
  end

  assign busy_o = (state_q != IDLE);
  assign done_o = (state_q == DONE);
  assign sclk_o = (state_q == HIGH);
  assign cs_n_o = (state_q == IDLE) || (state_q == DONE);
  assign mosi_o = (state_q != IDLE) && tx_q[7];
  assign rx_o   = rx_q;

  logic _unused;
  assign _unused = &{1'b0, miso_i};                 // remove this line once miso_i is used
endmodule
