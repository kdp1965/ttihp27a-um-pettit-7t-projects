/*
 * Copyright (c) 2026 Ken Pettit
 * SPDX-License-Identifier: Apache-2.0
 *
 * tt_um_pettit_adpcm_player - a self-playing uADPCM audio player for the 1x2 micro tile
 * of the 7T projects tile: the codes come from the flash of the Tiny Tapeout QSPI Pmod,
 * decoded by the Micro ADPCM's decoder (uadpcm_dec.v) into a PWM on the audio Pmod's pin.
 *
 * The flash (W25Q128, CS on uio[0], SCK uio[3], SD0-SD3 on uio[1], uio[2], uio[4], uio[5])
 * is read with Fast Read Quad Output (0x6B: command and address on SD0, eight dummy clocks,
 * then a nibble on SD3..SD0 per clock).  A track is one such read, as long as the track:
 * SCK runs at the sample rate and every clock brings one 4-bit code, so there is no
 * buffer, no byte to unpack and no address to count - the flash streams and the decoder
 * follows.  The command phases run at clk/4; the nibble is taken at the end of SCK's high
 * half.
 *
 * The flash image (tools/flash_image.py):
 *
 *   0x000  "PLAY"       0x004  tracks - 1 (0..15)      0x005..0x00F  0
 *   0x010 + 16 n  the entry of track n: its start (3 bytes, big-endian), half its clocks
 *                 per sample less one (2 bytes, big-endian), then the reader's fields
 *   the tracks: two codes a byte, the first in the high nibble, ended by the byte 0x88
 *               (the encoder never writes that byte inside a track)
 *
 * After reset (and 65536 clocks for the flash to be ready) the header and track 0's entry
 * are read and track 0 plays; at its end the next one, and after the last track 0 again.
 * Every transaction is CS low, 40 command clocks, the nibbles, CS high for 20 clocks;
 * the CS gap before an entry's read shifts the entry's address into the address
 * register, a constant nibble a step, where the entry's read then shifts the track's.
 *
 *   ui[0]  play / pause (a rising edge toggles; paused, the stream waits and the output
 *          is mid-scale)
 *   ui[1]  next track      ui[2]  previous track      (rising edges; they also resume)
 *   ui[3]  repeat the track     ui[6:5]  volume: 0 full, 1 -6 dB, 2 -12 dB, 3 -18 dB
 *   ui[7]  host mode: the codes come in on ui[3:0] (ui[3] the sign) with a strobe on ui[4]
 *          (a rising edge takes the code, which the host holds until the next one: the
 *          Micro ADPCM's contract), the uio pins are inputs (the host may program the
 *          flash meanwhile), the buttons are off; when it drops the player starts over
 *   uo[7]  PWM (the audio Pmod's pin)      uo[6]  its complement
 *   uo[5]  playing      uo[4]  bad flash image (no "PLAY" at 0: nothing more is read)
 *   uo[3:0]  the track
 *
 * The control flops are on the asynchronous rst_n; the address, the half period, the
 * code and the codec's registers are loaded before they are used and have none.  In reset
 * the QSPI pins are all inputs, so that a host can program the flash through them.
 */

`default_nettype none

module tt_um_pettit_adpcm_player #(
    parameter [15:0] START = 16'hFFFF   // the start-up delay's clocks (less 23)
) (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [5:0] uio_in,
    output wire [5:0] uio_out,
    output wire [5:0] uio_oe,
    input  wire       clk,
    input  wire       rst_n
);

  // ---------------------------------------------------------- the QSPI pins
  // (all inputs while in reset and in the host mode, ui[7]: the demo board's RP2 programs the
  // flash through the same pins with the project held in reset, or while it plays what it is fed)
  wire       host = ui_in[7];
  reg        cs_n, sck;
  wire       sd0_out, sd0_oe;
  wire [3:0] sd_in = {uio_in[5], uio_in[4], uio_in[2], uio_in[1]};
  assign uio_out = {2'b00, sck, 1'b0, sd0_out, cs_n};
  assign uio_oe  = {2'b00, rst_n & ~host, 1'b0, sd0_oe & ~host, rst_n & ~host};   // all inputs in reset and in the host mode

  // ------------------------------------------------------------ the buttons
  // ui[7] high is the host mode: the codes come from the host on ui[3:0] with a strobe on
  // ui[4] (the Micro ADPCM's contract), the buttons are off, and every uio pin is an input
  // so that the host can use the flash meanwhile; when ui[7] drops the player starts over
  // from the image's header (the image may be new, and a transaction cut short is lost)
  reg        host_q, host_qq;       // the mode one and two clocks ago: its edges restart the codec / the streamer
  wire       host_rise = host & ~host_q;
  wire       host_fall = ~host & host_q;
  reg  [3:0] s1, s2, s3;            // ui[4], ui[2:0] synchronized; a press (a strobe) is a rising edge
  wire [3:0] rise  = s2 & ~s3;
  wire [2:0] press = (host | host_q | host_qq) ? 3'b000 : rise[2:0];   // code bits still in the synchronizer at the exit are not presses
  wire       hstrobe = host & rise[3];
  wire       repeat_one = ui_in[3];
  wire [1:0] vol        = ui_in[6:5];

  // ---------------------------------------------------------------- state
  localparam [2:0] S_START = 3'd0,  // the delay after reset, then 11 steps shifting zeros into the address
                   S_CMD   = 3'd1,  // 0x6B, the address, the dummies, at clk/4
                   S_RD    = 3'd2,  // nibbles: the header, an entry, or the track
                   S_GAP   = 3'd3,  // CS high, 10 steps shifting the next entry's address
                   S_ERR   = 3'd4;  // a bad header: nothing more
  localparam [1:0] HDR = 2'd0, ENT = 2'd1, DAT = 2'd2;

  reg [2:0]  state;
  reg [1:0]  what;                  // the transaction in flight, or just finished (HDR after a button: an entry next)
  reg [15:0] pace;                  // clocks left in the half SCK period (the gap's step, the start-up delay)
  reg [15:0] hp1;                   // the track's half period less one
  reg [23:0] addr;                  // the command's address, MSB first
  reg [5:0]  cnt;                   // the transaction's bit (command), nibble (read) or step (gap)
  reg [3:0]  track, last;
  reg        paused, bad;
  reg [3:0]  code;
  reg        strobe, restart;

  wire active   = (state == S_CMD) || (state == S_RD);
  wire slow     = (state == S_RD) && (what == DAT);   // SCK at the sample rate
  wire hold     = (slow && paused) || host;             // the host mode leaves the flash alone
  wire tick     = (pace == 16'd0) && !hold;            // the end of a half period, or a step
  wire fall     = tick && sck;                         // SCK about to fall: the bit is done
  wire sample   = (state == S_RD) && fall;
  wire ent_next = (what != ENT);                       // the gap's transaction: an entry, else the track
  wire cnt9     = (cnt == 6'd9);

  // the pace: the start-up delay, then two clocks a half (a step), or the track's
  wire [15:0] load = (state == S_START && cnt == 6'd0) ? START : slow ? hp1 : 16'd1;

  // the next entry's address, 0x000010 + 16 track, as nibbles MSB first (then zeros)
  wire [4:0] entry = {1'b0, track} + 5'd1;
  reg  [3:0] gap_nib;
  always @* begin
    case (cnt[3:0])
      4'd3:    gap_nib = {3'b000, entry[4]};
      4'd4:    gap_nib = entry[3:0];
      default: gap_nib = 4'd0;
    endcase
  end
  wire [3:0] nib_in = (state == S_RD) ? sd_in : (state == S_GAP) ? gap_nib : 4'd0;
  wire shift4 = (sample && what == ENT) || (tick && ((state == S_GAP && ent_next) || state == S_START));
  wire shift1 = (state == S_CMD) && fall && (cnt[5:3] != 3'd0);     // the address out, bits 8..31

  // the command byte 0x6B, MSB first
  reg cmd_bit;
  always @* begin
    case (cnt[2:0])
      3'd0: cmd_bit = 1'b0; 3'd1: cmd_bit = 1'b1; 3'd2: cmd_bit = 1'b1; 3'd3: cmd_bit = 1'b0;
      3'd4: cmd_bit = 1'b1; 3'd5: cmd_bit = 1'b0; 3'd6: cmd_bit = 1'b1; default: cmd_bit = 1'b1;
    endcase
  end
  assign sd0_out = (cnt[5:3] == 3'd0) ? cmd_bit : addr[23];
  assign sd0_oe  = (state == S_CMD) && !cnt[5];                      // bits 0..31; released for the dummies

  // "PLAY", a nibble at a time
  reg [3:0] magic;
  always @* begin
    case (cnt[2:0])
      3'd0: magic = 4'h5; 3'd1: magic = 4'h0;     // P
      3'd2: magic = 4'h4; 3'd3: magic = 4'hC;     // L
      3'd4: magic = 4'h4; 3'd5: magic = 4'h1;     // A
      3'd6: magic = 4'h5; default: magic = 4'h9;  // Y
    endcase
  end

  wire [3:0] track_fwd  = (track == last) ? 4'd0 : track + 4'd1;
  wire [3:0] track_back = (track == 4'd0) ? last : track - 4'd1;
  wire       marker     = cnt[0] && (code == 4'h8) && (sd_in == 4'h8);   // the byte 0x88: the track's end

  // ------------------------------------------------- the datapath, no reset
  always @(posedge clk) begin
    if (shift4)      {addr, hp1} <= {addr[19:0], hp1, nib_in};
    else if (shift1) addr        <= {addr[22:0], 1'b0};
    if (sample && what == DAT) code <= sd_in;
  end

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state  <= S_START;
      what   <= HDR;
      pace   <= 16'd0;
      cnt    <= 6'd0;
      track  <= 4'd0;
      last   <= 4'd0;
      paused <= 1'b0;
      bad    <= 1'b0;
      strobe <= 1'b0;
      restart <= 1'b0;
      cs_n   <= 1'b1;
      sck    <= 1'b0;
      {s1, s2, s3} <= 12'd0;
      {host_qq, host_q} <= 2'b00;
    end else begin
      {s1, s2, s3} <= {ui_in[4], ui_in[2:0], s1, s2};
      {host_qq, host_q} <= {host_q, host};
      strobe  <= 1'b0;
      restart <= 1'b0;

      if (!hold) begin
        pace <= tick ? load : pace - 16'd1;
        if (tick) sck <= active & ~sck;
      end

      case (state)
        S_START: if (tick) begin
          cnt <= cnt + 6'd1;
          if (cnt == 6'd11) begin cs_n <= 1'b0; cnt <= 6'd0; state <= S_CMD; end
        end

        S_CMD: if (fall) begin
          cnt <= cnt + 6'd1;
          if (cnt == 6'd39) begin cnt <= 6'd0; state <= S_RD; end
        end

        S_RD: if (fall) begin
          cnt <= cnt + 6'd1;
          case (what)
            HDR: begin
              if (!cnt[3] && sd_in != magic) bad <= 1'b1;
              if (cnt9) begin last <= sd_in; cnt <= 6'd0; state <= S_GAP; end
            end
            ENT: if (cnt9) begin cnt <= 6'd0; state <= S_GAP; end
            default: begin                                            // DAT
              if (marker) begin
                track <= repeat_one ? track : track_fwd;
                cnt   <= 6'd0;
                state <= S_GAP;
              end else strobe <= 1'b1;
            end
          endcase
        end

        S_GAP: begin
          cs_n <= 1'b1;
          if (tick) begin
            cnt <= cnt + 6'd1;
            if (cnt9) begin
              if (bad) state <= S_ERR;
              else begin
                what    <= ent_next ? ENT : DAT;
                restart <= ~ent_next;                                 // the track starts from the codec's reset state
                cs_n    <= 1'b0;
                cnt     <= 6'd0;
                state   <= S_CMD;
              end
            end
          end
        end

        default: ;                                                    // S_ERR
      endcase

      // the buttons, once the header is in; next / previous end whatever is in flight
      // and have the gap read the new track's entry (last, so a press is never lost)
      if (state != S_START && state != S_ERR) begin
        if (press[0]) paused <= ~paused;
        if (press[1] || press[2]) begin
          track  <= press[1] ? track_fwd : track_back;
          what   <= HDR;
          paused <= 1'b0;
          cs_n   <= 1'b1;
          sck    <= 1'b0;
          cnt    <= 6'd0;
          state  <= S_GAP;
        end
      end

      // the host let go of the flash: start over from the header, as after a reset
      if (host_fall) begin
        state  <= S_START;
        what   <= HDR;
        cnt    <= 6'd0;
        pace   <= 16'd0;                                              // the start-up delay from zero, not after the frozen remainder
        track  <= 4'd0;
        bad    <= 1'b0;
        paused <= 1'b0;
        cs_n   <= 1'b1;
        sck    <= 1'b0;
      end
    end
  end

  // ------------------------------------------------------------ the decoder
  wire pwm, busy;
  uadpcm_dec dec (
      .clk    (clk),
      .rst_n  (rst_n),
      .code   (host ? ui_in[3:0] : code),
      .strobe (host ? hstrobe : strobe),
      .restart(restart | host_rise),
      .vol    (vol),
      .mute   (paused),
      .pwm    (pwm),
      .busy   (busy)
  );

  wire playing = slow && !paused && !host;
  assign uo_out = {pwm, rst_n & ~pwm, playing, bad, track};   // both PWM pins low in reset

  wire _unused = &{uio_in[3], uio_in[0], busy, 1'b0};

endmodule
