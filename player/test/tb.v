`default_nettype none
`timescale 1ns / 1ps

/* The player on its own with a flash on its QSPI pins; test.py drives the rest. */
module tb ();

  initial begin
    $dumpfile("tb.fst");
    $dumpvars(0, tb);
    #1;
  end

  reg clk;
  reg rst_n;
  reg [7:0] ui_in;
  reg [5:0] uio_drive;        // what the bench puts on the uio pins the flash does not drive
  wire [7:0] uo_out;
  wire [5:0] uio_out;
  wire [5:0] uio_oe;
  wire [5:0] uio_in;

  wire fdrive;
  wire [3:0] fq;
  flash_model flash (
      .cs_n  (uio_out[0]),
      .sck   (uio_out[3]),
      .sd0_in(uio_oe[1] ? uio_out[1] : 1'b1),
      .drive (fdrive),
      .q     (fq)
  );
  // SD3..SD0 are uio[5], uio[4], uio[2], uio[1]
  assign uio_in = fdrive ? {fq[3], fq[2], uio_drive[3], fq[1], fq[0], uio_drive[0]} : uio_drive;

  tt_um_pettit_adpcm_player
`ifndef GL_TEST
  #(.START(16'd255))          // not 65536 clocks before the first command at RTL
`endif
  user_project (
      .ui_in  (ui_in),
      .uo_out (uo_out),
      .uio_in (uio_in),
      .uio_out(uio_out),
      .uio_oe (uio_oe),
      .clk    (clk),
      .rst_n  (rst_n)
  );

endmodule
