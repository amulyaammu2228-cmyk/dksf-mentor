// -----------------------------------------------------------------------------
// A5 spi_xfer_props: assertions for the SPI transfer controller. YOU write the properties.
// Every port of spi_xfer comes IN here; this module only watches. Write these four properties;
// README.md, A5, explains each one.
//   SP1  SCLK is low whenever CS is high (cs_n_o = 1)
//   SP2  start in a cycle that is not busy is accepted: busy in the next cycle
//   SP3  in the cycle after done, the controller is not busy
//   SP4  no transfer is busy for more than 19 cycles in a row  (a counter plus an immediate assertion)
// Give every assertion a label and an else $error("...") message.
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
  // TODO: SP1, SP2, SP3, SP4.

endmodule
