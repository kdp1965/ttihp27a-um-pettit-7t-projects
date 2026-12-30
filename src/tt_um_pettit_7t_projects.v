/*
 * Copyright (c) 2026 Ken Pettit
 * SPDX-License-Identifier: Apache-2.0
 *
 * tt_um_pettit_7t_projects: the shuttle's micro tile container (tt-support-tools
 * tt/microtile/container) with the left column made one slot. Three hardened tiles in a
 * 1x1 tile, one selected by uio_in[7:6]:
 *
 *   1x  tall    the 1x2 micro tile (96.48 x 141.12 um, the left column): clk, rst_n, ui_in
 *               and uo_out as a micro tile's, plus uio[6:0] in, out and enable
 *   00  proj2   the lower right micro tile
 *   01  proj4   the upper right micro tile
 *
 * The unselected tiles see clk, rst_n and ui_in low. uio[6:0] belong to the tall tile:
 * inputs while another tile is selected (uio[6] is then the right tiles' select). With a
 * QSPI Pmod on uio, uio[7] high deselects its second PSRAM, and the tall tile has the flash
 * (CS on uio[0]) and the first PSRAM (CS on uio[6]).
 *
 * The slot modules are black boxes (harden/tall_container.py writes them); the hardened
 * tiles take their place in the assembled layout and netlist (harden/build.py assemble).
 */

`default_nettype none

module tt_um_pettit_7t_projects (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  wire sel_tall  = uio_in[7];
  wire sel_proj2 = ~uio_in[7] & ~uio_in[6];
  wire sel_proj4 = ~uio_in[7] &  uio_in[6];
  wire [7:0] uo_out_tall, uo_out_proj2, uo_out_proj4;
  wire [6:0] uio_out_tall, uio_oe_tall;

  assign uo_out  = sel_tall ? uo_out_tall : sel_proj4 ? uo_out_proj4 : uo_out_proj2;
  assign uio_out = {1'b0, sel_tall ? uio_out_tall : 7'h00};
  assign uio_oe  = {1'b0, sel_tall ? uio_oe_tall : 7'h00};

  tt_microtile_tall_slot tall (
      .rst_n  (sel_tall ? rst_n : 1'b0),
      .clk    (sel_tall ? clk : 1'b0),
      .ui_in  (sel_tall ? ui_in : 8'h00),
      .uio_in (sel_tall ? uio_in[6:0] : 7'h00),
      .uo_out (uo_out_tall),
      .uio_out(uio_out_tall),
      .uio_oe (uio_oe_tall)
  );

  tt_microtile_slot proj2 (
      .rst_n (sel_proj2 ? rst_n : 1'b0),
      .clk   (sel_proj2 ? clk : 1'b0),
      .ui_in (sel_proj2 ? ui_in : 8'h00),
      .uo_out(uo_out_proj2)
  );

  tt_microtile_slot proj4 (
      .rst_n (sel_proj4 ? rst_n : 1'b0),
      .clk   (sel_proj4 ? clk : 1'b0),
      .ui_in (sel_proj4 ? ui_in : 8'h00),
      .uo_out(uo_out_proj4)
  );

  wire _unused = &{ena, 1'b0};

endmodule
