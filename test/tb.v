`default_nettype none
`timescale 1ns / 1ps

/* The assembled tile with the full Tiny Tapeout interface; test.py drives it: the select
 * on sel (uio_in[7:6]), the tall tile's uio inputs on uio_drive, and, with flash_en, a
 * flash (the player repository's test/flash_model.v) on the QSPI Pmod's pins for the player. */
module tb ();

  initial begin
    $dumpfile("tb.fst");
    $dumpvars(0, tb);
    #1;
  end

  reg clk;
  reg rst_n;
  reg ena;
  reg [7:0] ui_in;
  reg [1:0] sel;
  reg [5:0] uio_drive;
  reg flash_en;
  wire [7:0] uio_in;
  wire [7:0] uo_out;
  wire [7:0] uio_out;
  wire [7:0] uio_oe;

  initial begin
    sel = 0; uio_drive = 0; flash_en = 0;
  end

  wire fdrive;
  wire [3:0] fq;
  flash_model flash (
      .cs_n  (flash_en ? uio_out[0] : 1'b1),
      .sck   (uio_out[3]),
      .sd0_in(uio_oe[1] ? uio_out[1] : 1'b1),
      .drive (fdrive),
      .q     (fq)
  );
  // SD3..SD0 are uio[5], uio[4], uio[2], uio[1]
  assign uio_in = {sel, fdrive ? {fq[3], fq[2], uio_drive[3], fq[1], fq[0], uio_drive[0]} : uio_drive};

  tt_um_pettit_7t_projects user_project (
      .ui_in  (ui_in),    // Dedicated inputs
      .uo_out (uo_out),   // Dedicated outputs
      .uio_in (uio_in),   // IOs: Input path
      .uio_out(uio_out),  // IOs: Output path
      .uio_oe (uio_oe),   // IOs: Enable path (active high: 0=input, 1=output)
      .ena    (ena),      // enable - goes high when design is selected
      .clk    (clk),      // clock
      .rst_n  (rst_n)     // not reset
  );

endmodule
