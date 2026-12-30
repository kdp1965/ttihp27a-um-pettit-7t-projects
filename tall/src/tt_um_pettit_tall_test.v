/*
 * Copyright (c) 2026 Ken Pettit
 * SPDX-License-Identifier: Apache-2.0
 *
 * tt_um_pettit_tall_test: the first design in the 1x2 micro tile, there to prove the
 * tile's integration into the container (the 36 pins, the power straps, the netlists).
 * Every pin is reachable from the bench:
 *
 *   ui_in[7]        drive the seven uio pins (uio_oe[6:0] = 1) or leave them inputs
 *   ui_in[6] = 0    uo_out = {ui_in[7], uio_in[6:0]}           (uio_in read back)
 *                   uio_out = {^ui_in[5:0], ui_in[5:0]}        (ui_in sent out on uio, its parity on uio[6])
 *   ui_in[6] = 1    uo_out = count[7:0], uio_out = count[24:18] of a free-running
 *                   24-bit counter (clk, cleared by rst_n)
 */

`default_nettype none

module tt_um_pettit_tall_test (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [6:0] uio_in,   // IOs: Input path (the tile has seven)
    output wire [6:0] uio_out,  // IOs: Output path
    output wire [6:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  reg [24:0] count;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) count <= 25'd0;
    else count <= count + 25'd1;
  end

  assign uio_oe  = {7{ui_in[7]}};
  assign uio_out = ui_in[6] ? count[24:18] : {^ui_in[5:0], ui_in[5:0]};
  assign uo_out  = ui_in[6] ? count[7:0] : {ui_in[7], uio_in};

endmodule
