/*
 * Copyright (c) 2026 Ken Pettit
 * SPDX-License-Identifier: Apache-2.0
 *
 * tt_um_pettit_7t_projects: the shuttle's micro tile container (tt-support-tools
 * tt/microtile/container) with the left column made one slot. Three hardened tiles in a
 * 1x1 tile, one selected by uio_in[7:6]:
 *
 *   3   tall    the 1x2 micro tile (96.48 x 135.24 um, the left column): clk, rst_n, ui_in
 *               and uo_out as a micro tile's, plus uio[5:0] in, out and enable
 *   0   proj2   the lower right micro tile
 *   1   proj4   the upper right micro tile
 *   2   (none: uo_out reads 0)
 *
 * The unselected tiles see clk, rst_n and ui_in low. uio[5:0] belong to the tall tile:
 * inputs while another tile is selected. With a QSPI Pmod on uio, 3 on uio[7:6] also
 * deselects the two PSRAMs and leaves the flash to the tall tile.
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

  wire [1:0] sel = uio_in[7:6];
  wire [7:0] uo_out_tall, uo_out_proj2, uo_out_proj4;
  wire [5:0] uio_out_tall, uio_oe_tall;

  assign uo_out  = sel == 2'd3 ? uo_out_tall : sel == 2'd0 ? uo_out_proj2 : sel == 2'd1 ? uo_out_proj4 : 8'h00;
  assign uio_out = {2'b00, sel == 2'd3 ? uio_out_tall : 6'h00};
  assign uio_oe  = {2'b00, sel == 2'd3 ? uio_oe_tall : 6'h00};

  tt_microtile_tall_slot tall (
      .rst_n  (sel == 2'd3 ? rst_n : 1'b0),
      .clk    (sel == 2'd3 ? clk : 1'b0),
      .ui_in  (sel == 2'd3 ? ui_in : 8'h00),
      .uio_in (sel == 2'd3 ? uio_in[5:0] : 6'h00),
      .uo_out (uo_out_tall),
      .uio_out(uio_out_tall),
      .uio_oe (uio_oe_tall)
  );

  tt_microtile_slot proj2 (
      .rst_n (sel == 2'd0 ? rst_n : 1'b0),
      .clk   (sel == 2'd0 ? clk : 1'b0),
      .ui_in (sel == 2'd0 ? ui_in : 8'h00),
      .uo_out(uo_out_proj2)
  );

  tt_microtile_slot proj4 (
      .rst_n (sel == 2'd1 ? rst_n : 1'b0),
      .clk   (sel == 2'd1 ? clk : 1'b0),
      .ui_in (sel == 2'd1 ? ui_in : 8'h00),
      .uo_out(uo_out_proj4)
  );

  wire _unused = &{ena, 1'b0};

endmodule
