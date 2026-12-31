`default_nettype none
`timescale 1ns / 1ps

/* The assembled tile with the full Tiny Tapeout interface; test.py drives it: the select
 * on sel (uio_in[7:6]: uio[7] alone selects the tall tile, which then has uio[6] too), the
 * tall tile's uio inputs on uio_drive, the ui pins on ui_drive
 * (ui[0] is the chain's while chain_en is set), and for the TTLC-lite, with flash_en, the
 * QSPI Pmod's flash and first PSRAM (the TTLC-lite repository's test/flash_model.v and
 * psram_model.v, the PSRAM's select uio[6]) on its pins and one 74HC595 / 74HC165 pair (16
 * outputs, 16 inputs) on its chain pins uo[2:0] / ui[0]. */
module tb ();

  initial begin
    $dumpfile("tb.fst");
    $dumpvars(0, tb);
    #1;
  end

  reg clk;
  reg rst_n;
  reg ena;
  reg [7:0] ui_drive;
  reg [1:0] sel;
  reg [6:0] uio_drive;
  reg flash_en, chain_en;
  wire [7:0] uio_in;
  wire [7:0] uo_out;
  wire [7:0] uio_out;
  wire [7:0] uio_oe;

  initial begin
    sel = 0; uio_drive = 0; flash_en = 0; chain_en = 0; ui_drive = 0;
  end

  wire fdrive;
  wire [3:0] fq;
  flash_model flash (
      .cs_n  (flash_en ? uio_out[0] : 1'b1),
      .sck   (uio_out[3] & rst_n),    // SCK once the tile is out of reset: the gate-level bench's power-up deposit moves the pins inside it
      .sd0_in(uio_oe[1] ? uio_out[1] : 1'b1),
      .drive (fdrive),
      .q     (fq)
  );
  wire pdrive, pso;
  psram_model psram (
      .cs_n (flash_en ? uio_out[6] | !rst_n : 1'b1),    // deselected in reset: the deposit moves the pins
      .sck  (uio_out[3] & rst_n),
      .si   (uio_oe[1] ? uio_out[1] : 1'b1),
      .drive(pdrive),
      .so   (pso)
  );
  // The TTLC-lite's external I/O device (the XIO accesses' select is its uo[7]): a second PSRAM model
  wire xdrive, xso;
  psram_model xdev (
      .cs_n (flash_en ? uo_out[7] | !rst_n : 1'b1),
      .sck  (uio_out[3] & rst_n),
      .si   (uio_oe[1] ? uio_out[1] : 1'b1),
      .drive(xdrive),
      .so   (xso)
  );
  // SD3..SD0 are uio[5], uio[4], uio[2], uio[1] (SD1 the PSRAM's and the external device's SO
  // too); uio[6] is the tall tile's seventh pin while it is selected (the host leaves it to the
  // bench's uio_drive), the right tiles' select otherwise
  assign uio_in = {sel[1], sel[1] ? uio_drive[6] : sel[0], fdrive ? {fq[3], fq[2], uio_drive[3], fq[1], fq[0], uio_drive[0]}
                                                                  : {uio_drive[5:3], pdrive ? pso : xdrive ? xso : uio_drive[2], uio_drive[1:0]}};

  // The chain (the TTLC-lite's bench): two 74HC595 (shift on the clock's rising edge,
  // outputs on the latch's rising edge) and two 74HC165 (loaded while the latch is low,
  // shifted on the clock's rising edge, the last stage's Q7 the design's input); quiet
  // while another tile drives uo_out
  wire scan_out = uo_out[0], scan_clk = uo_out[1] & chain_en, scan_latch = uo_out[2] & chain_en;
  reg [15:0] sr595 = 0, q595 = 0, sr165 = 0;
  reg [15:0] chain_in = 0;
  integer    nscan = 0;       // scans completed: the latch pulse that follows the 16 shifts
  reg        shifted = 0;
  always @(posedge scan_clk) begin sr595 <= {sr595[14:0], scan_out}; shifted <= 1; end
  always @(posedge scan_latch) begin
    q595 <= sr595;
    if (shifted) nscan <= nscan + 1;
    shifted <= 0;
  end
  always @(posedge scan_clk or negedge scan_latch)
    if (!scan_latch) sr165 <= chain_in;
    else sr165 <= {sr165[14:0], 1'b0};
  wire [7:0] ui_in = chain_en ? {ui_drive[7:1], sr165[15]} : ui_drive;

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
