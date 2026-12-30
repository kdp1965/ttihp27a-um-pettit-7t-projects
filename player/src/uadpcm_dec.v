/*
 * Copyright (c) 2026 Ken Pettit
 * SPDX-License-Identifier: Apache-2.0
 *
 * uadpcm_dec - the uADPCM decoder and PWM of tt_um_pettit_adpcm (the Micro ADPCM tile),
 * as a module: the code comes from inside the chip with a one-clock strobe instead of
 * from a pin with a synchronizer, a restart puts the predictor and the step back to their
 * reset values (every track starts from them), and the PWM takes a volume (an attenuation
 * of 0, 6, 12 or 18 dB) and a mute.
 *
 * The codec (test/uadpcm.py) is an adaptive differential PCM whose two updates are
 * shifts and adds of the step size, with no table.  For a code {sgn, m[2:0]}, a 16-bit
 * predictor (0x8000 after reset) and a 16-bit step (16 after reset):
 *
 *     pred -/+= step>>3 + (m2 ? step : 0) + (m1 ? step>>1 : 0) + (m0 ? step>>2 : 0)
 *     step   = m2 ? step + (step >> (3 - m[1:0])) : step - (step >> 4)
 *
 * Everything is bit-serial: the predictor and the step are two shift registers (loaded by
 * the pass after reset or a restart, so without a reset of their own) that
 * rotate all the time, least significant bit first, once every 16 clocks; one full adder
 * adds (or subtracts) a tap of the step register to whichever register is being updated
 * as it goes by.  A sample is five such passes, 80 clocks; the code must be held until
 * the next strobe.  There are no clamps: the encoder never emits a code that would
 * overflow.
 *
 * Two rotations are one PWM period of 32 clocks (1.56 MHz at 50 MHz).  At its start the
 * registers are back in place and the top 5 bits of the attenuated sample are taken as
 * the duty; the next 5 feed a first-order sigma-delta whose carry lengthens the pulse by
 * one clock.  In reset the output toggles every clock, which is mid-scale too.
 */

`default_nettype none

module uadpcm_dec #(
    parameter SD = 5            // sigma-delta bits below the 5 PWM bits
) (
    input  wire       clk,
    input  wire       rst_n,    // asynchronous
    input  wire [3:0] code,     // {sgn, m[2:0]}, held until the next strobe
    input  wire       strobe,   // one clock: a new code
    input  wire       restart,  // one clock: back to the reset state, over the next pass
    input  wire [1:0] vol,      // 0 full, 1 half, 2 a quarter, 3 an eighth
    input  wire       mute,     // mid-scale
    output wire       pwm,
    output wire       busy      // a sample is being decoded
);

  wire       sgn = code[3];
  wire [2:0] m   = code[2:0];

  // ----------------------------------------------------------------- time
  reg  [4:0] ramp;                  // the PWM period; ramp[3:0] is the bit going by
  wire [3:0] i     = ramp[3:0];
  wire       last  = &i;            // the last bit of a pass
  wire       first = ~|i;

  // --------------------------------------------------------- the datapath
  reg [15:0] pred, step;
  reg  [2:0] phase;                 // 0 idle, 1..4 the predictor's passes, 5 the step's
  reg        init;                  // the pass after reset (or a restart): loads 0x8000 and 16
  reg        cy;
  reg        pend;                  // a code is waiting for the next pass
  reg        again;                 // a restart is waiting for the next pass

  wire to_step = (phase == 3'd5);
  wire to_pred = ~to_step;

  // this pass: add or subtract step >> k, or nothing
  reg [2:0] k;
  reg       en, sub;
  always @* begin
    case (phase)
      3'd1:    begin k = 3'd3; en = 1'b1; sub = sgn; end
      3'd2:    begin k = 3'd0; en = m[2]; sub = sgn; end
      3'd3:    begin k = 3'd1; en = m[1]; sub = sgn; end
      3'd4:    begin k = 3'd2; en = m[0]; sub = sgn; end
      3'd5:    begin k = m[2] ? {1'b0, ~m[1:0]} : 3'd4; en = 1'b1; sub = ~m[2]; end
      default: begin k = 3'd0; en = 1'b0; sub = 1'b0; end
    endcase
  end

  // bit i + k of the step is at step[k]; past bit 15 it is 0
  wire [4:0] ik   = {1'b0, i} + {2'b00, k};
  wire       tap  = step[k] & ~ik[4];
  wire       a    = to_step ? step[0] : pred[0];
  wire       b    = en & (tap ^ sub);
  wire       cin  = first ? (en & sub) : cy;
  wire       sum  = a ^ b ^ cin;
  wire       cout = (a & b) | (a & cin) | (b & cin);

  always @(posedge clk) begin
    cy   <= cout;
    pred <= {init ? last       : (to_pred ? sum : pred[0]), pred[15:1]};
    step <= {init ? (i == 4'd4) : (to_step ? sum : step[0]), step[15:1]};
  end

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      ramp  <= 5'd0;
      init  <= 1'b1;
      phase <= 3'd0;
      pend  <= 1'b0;
      again <= 1'b0;
    end else begin
      ramp <= ramp + 5'd1;

      if (strobe)  pend  <= 1'b1;
      if (restart) again <= 1'b1;
      if (last) begin
        init <= again;              // a whole pass of constants, whatever was going on
        if (again) begin
          again <= 1'b0;
          phase <= 3'd0;
          pend  <= 1'b0;
        end
        else if (init)          phase <= 3'd0;
        else if (phase == 3'd0) begin
          if (pend) begin
            phase <= 3'd1;
            if (!strobe) pend <= 1'b0;
          end
        end else                phase <= (phase == 3'd5) ? 3'd0 : phase + 3'd1;
      end
    end
  end

  assign busy = pend | (phase != 3'd0);

  // ------------------------------------------------------------------ PWM
  // The sample about mid-scale, attenuated: offset binary to two's complement is the top
  // bit flipped, an arithmetic shift, and back.
  wire signed [15:0] s = $signed(pred ^ 16'h8000) >>> vol;
  wire        [15:0] v = mute ? 16'h8000 : (s ^ 16'h8000);

  reg [4:0]    duty;
  reg [SD-1:0] acc;
  reg          extra;
  reg          pwm_r;
  wire         zero = (ramp == 5'd0);
  wire         load = zero & ~init;     // not before the constants are in
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      {extra, acc} <= {(SD + 1) {1'b0}};
      duty         <= 5'd16;
    end else if (load) begin
      {extra, acc} <= {1'b0, acc} + {1'b0, v[10:11-SD]};
      duty         <= v[15:11];
    end
  end
  // High from ramp 1 for duty (+1) clocks.  Low throughout the reset: the clock may be
  // anything then (the demo board's SDK clocks a freshly enabled design at 100 Hz, and a
  // flop toggling at that pace is a 50 Hz square wave on the speaker); the mid-scale PWM
  // that follows the reset is one step up from it.  The one flop that is not reset.
  always @(posedge clk)
    pwm_r <= rst_n & ~zero & ({1'b0, ramp} <= {1'b0, duty} + {5'd0, extra});
  assign pwm = pwm_r;

endmodule
