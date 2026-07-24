\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
// Converted to TL-Verilog by Claude.

// The guts of module serv_bufreg2.
\TLV serv_bufreg2(/_top)
   |default
      @0
         /*
          Before a store operation, the data to be written needs to be shifted into
          place. Depending on the address alignment, we need to shift different
          amounts. One formula for calculating this is to say that we shift when
          i_lsb + i_bytecnt < 4. Unfortunately, the synthesis tools don't seem to be
          clever enough so the hideous expression below is used to achieve the same
          thing in a more optimal way.
          */
         $byte_valid
           = (! $lsb[0] & ! $lsb[1])         |
             (! $bytecnt[0] & ! $bytecnt[1]) |
             (! $bytecnt[1] & ! $lsb[1])     |
             (! $bytecnt[1] & ! $lsb[0])     |
             (! $bytecnt[0] & ! $lsb[1]);

         $op_b[B : 0] = $op_b_sel ? $rs2 : $imm;

         $shift_en = $shift_op ? ($en & $init & ($bytecnt == 2'b00)) : ($en & $byte_valid);

         $cnt_en = ($shift_op & (! $init | ($cnt_done & $sh_right)));

         /* The dat register has three different use cases for store, load and
          shift operations.
          store : Data to be written is shifted to the correct position in dat during
                  init by shift_en and is presented on the data bus as o_wb_dat
          load  : Data from the bus gets latched into dat during i_wb_ack and is then
                  shifted out at the appropriate time to end up in the correct
                  position in rd
          shift : Data is shifted in during init. After that, the six LSB are used as
                  a downcounter (with bit 5 initially set to 0) that trigger
                  o_sh_done when they wrap around to indicate that
                  the requested number of shifts have been performed
          */

         // if (W == 1)
         m5_if_eq_block(m5_cond_w_eq_1, 1, ['
         $cnt_next[7 : 0] = {$op_b, $dhi[7], $dhi[5 : 0] - 6'd1};
         '], ['
         // else (W == 4)
         $cnt_next[7 : 0] = {$op_b[3 : 2], $dhi[5 : 0] - 6'd4};
         '])

         $dat_shamt[7 : 0] = $cnt_en ?
            //Down counter mode
            $cnt_next :
            //Shift reg mode
            {$op_b, $dhi[7 : W]};

         $sh_done = $dat_shamt[5];

         $qq[B : 0] =
            ({W{($lsb == 2'd3)}} & $dat_out[W + 23 : 24]) |
            ({W{($lsb == 2'd2)}} & $dat_out[W + 15 : 16]) |
            ({W{($lsb == 2'd1)}} & $dat_out[W + 7 : 8])   |
            ({W{($lsb == 2'd0)}} & $dat_out[W - 1 : 0]);

         // High and low data words form a 32-bit word
         $dat_out[31 : 0] = {$dhi, $dlo};

         $en_dat = $shift_en | $load;
         $en_dhi = $en_dat | $cnt_en;

         <<1$dhi[7 : 0] = $en_dhi ?
                            ($load ? $dat[31 : 24] : $dat_shamt & {2'b11, ! ($shift_op & $cnt7 & ! $cnt_en), 5'b11111}) :
                            $dhi;
         <<1$dlo[23 : 0] = $en_dat ?
                            ($load ? $dat[23 : 0] : {$dhi[B : 0], $dlo[23 : W]}) :
                            $dlo;

\SV
module serv_bufreg2
  #(parameter W = 1,
    //Internally calculated. Do not touch
    parameter B=W-1)
  (
   input wire         i_clk,
   //State
   input wire         i_en,
   input wire         i_init,
   input wire         i_cnt7,
   input wire         i_cnt_done,
   input wire         i_sh_right,
   input wire [1:0]   i_lsb,
   input wire [1:0]   i_bytecnt,
   output wire        o_sh_done,
   //Control
   input wire         i_op_b_sel,
   input wire         i_shift_op,
   //Data
   input wire [B:0]   i_rs2,
   input wire [B:0]   i_imm,
   output wire [B:0]  o_op_b,
   output wire [B:0]  o_q,
   //External
   output wire [31:0] o_dat,
   input wire         i_load,
   input wire [31:0]  i_dat);

   wire clk = i_clk;
\TLV
   // Connect Verilog inputs:
   |default
      @0
         $en        = *i_en;
         $init      = *i_init;
         $cnt7      = *i_cnt7;
         $cnt_done  = *i_cnt_done;
         $sh_right  = *i_sh_right;
         $lsb[1 : 0]      = *i_lsb;
         $bytecnt[1 : 0]  = *i_bytecnt;
         $op_b_sel  = *i_op_b_sel;
         $shift_op  = *i_shift_op;
         $rs2[B : 0]      = *i_rs2;
         $imm[B : 0]      = *i_imm;
         $load      = *i_load;
         $dat[31 : 0]     = *i_dat;
   m5+serv_bufreg2(/top)
   // Connect Verilog outputs:
   |default
      @0
         *o_op_b[B : 0]  = $op_b;
         *o_sh_done      = $sh_done;
         *o_q[B : 0]     = $qq;
         *o_dat[31 : 0]  = $dat_out;
\SV
   endmodule
