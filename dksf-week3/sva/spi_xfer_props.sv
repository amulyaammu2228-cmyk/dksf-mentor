// -----------------------------------------------------------------------------
// A5 spi_xfer_props: assertions for the SPI transfer controller.
// -----------------------------------------------------------------------------
module spi_xfer_props (
  input logic       clk,
  input logic       rst_n,
  input logic       start_i,
  input logic [7:0] tx_i,
  input logic       miso_i,
  input logic       busy_o,
  input logic       done_o,
  input logic [7:0] rx_o,
  input logic       sclk_o,
  input logic       mosi_o,
  input logic       cs_n_o
);

  // SP1: SCLK must be low whenever chip select is inactive
  sp1_cs_sclk: assert property (
    @(posedge clk)
    disable iff (!rst_n)
    cs_n_o |-> !sclk_o
  ) else $error("SP1: SCLK is high while CS is inactive");

  // SP2: A start request while idle must make the controller busy next cycle
  sp2_start_busy: assert property (
    @(posedge clk)
    disable iff (!rst_n)
    (start_i && !busy_o) |=> busy_o
  ) else $error("SP2: start request was not accepted");

  // SP3: Controller must not be busy in the cycle after done
  sp3_done_idle: assert property (
    @(posedge clk)
    disable iff (!rst_n)
    done_o |=> !busy_o
  ) else $error("SP3: controller busy after done");

  // SP4: Count consecutive busy cycles
  logic [4:0] busy_count_q;

  always_ff @(posedge clk) begin
    if (!rst_n) begin
      busy_count_q <= 5'd0;
    end else if (busy_o) begin
      sp4_busy_limit: assert (busy_count_q < 5'd19)
        else $error("SP4: transfer busy for more than 19 cycles");

      if (busy_count_q < 5'd20)
        busy_count_q <= busy_count_q + 5'd1;
    end else begin
      busy_count_q <= 5'd0;
    end
  end

endmodule
