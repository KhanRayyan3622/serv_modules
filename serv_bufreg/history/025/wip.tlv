\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
// Converted to TL-Verilog by Claude.

// The guts of module serv_bufreg.
\TLV serv_bufreg(/_top)
   |default
      @0
         // Clear LSB mask: bit 0 set when cnt0 & clr_lsb input, upper bits zero
         $clr_lsb[B:0] = {{B{1'b0}}, $cnt0 & $clr_lsb_in};

         // Adder: RS1 + IMM (masked) + carry register
         {$cy, $qq[B:0]} = {1'b0, ($rs1 & {W{$rs1_en}})} + {1'b0, ($imm & {W{$imm_en}} & ~ $clr_lsb)} + $cc_r;

         //Make sure carry is cleared before loading new data
         <<1$cc_r[B:0] = {{B{1'b0}}, $cy & $en};

         // if (W == 1)
         m5_if_eq_block(m5_cond_w_eq_1, 1, ['
         $data_hi_w1[29:0] = {$init ? $qq : {W{$data[31] & $sh_signed}}, $data[31 : 3]};
         $data_lo_w1[1:0] = {$init ? $qq : $data[2], $data[1]};
         <<1$data[31:0] = {$en ? $data_hi_w1 : $data[31 : 2],
                           ($init ? ($cnt0 | $cnt1) : $en) ? $data_lo_w1 : $data[1 : 0]};
         $lsb_out[1:0] = (MDU & $mdu_op) ? 2'b00 : $data[1 : 0];
         $qq_out[B:0] = $data[0] & {W{$en}};
         '], ['
         // if (W == 4)
         $shift_amount[2:0]
           = ! $shift_op ? 3'd3 :
             $right_shift_op ? (3'd3 + {1'b0, $shamt[1 : 0]}) :
             ({1'b0, ~ $shamt[1 : 0]});
         <<1$lsb[1:0] = ($en & $cnt0) ? $qq[1 : 0] : $lsb;
         <<1$data[31:0] = $en ? {$init ? $qq : {W{$sh_signed & $data[31]}}, $data[31 : W]} : $data;
         <<1$data_tail[W-2:0] = $en ? $data[B : 1] & {B{ ~ $cnt_done}} : $data_tail;
         \SV_plus
            // muxdata: Verilog (dynamic +: part-select on TLV pipesignal unsupported by SandPiper)
            // Deviation: o_lsb and o_q assigned here rather than in consolidated output section.
            wire [2\*W+B-2:0] muxdata = {$data[W + B - 1 : 0], $data_tail};
            assign *o_lsb = (MDU & $mdu_op) ? 2'b00 : $lsb;
            assign *o_q = $en ? muxdata[{1'b0, $shift_amount} +: W] : {W{1'b0}};
         '])

\SV
module serv_bufreg #(
      parameter [0:0] MDU = 0,
      parameter W = 1,
      parameter B = W-1
)(
   input wire         i_clk,
   //State
   input wire         i_cnt0,
   input wire         i_cnt1,
   input wire         i_cnt_done,
   input wire         i_en,
   input wire         i_init,
   input wire         i_mdu_op,
   output wire [1:0]  o_lsb,
   //Control
   input wire         i_rs1_en,
   input wire         i_imm_en,
   input wire         i_clr_lsb,
   input wire         i_shift_op,
   input wire         i_right_shift_op,
   input wire [2:0]   i_shamt,
   input wire         i_sh_signed,
   //Data
   input wire [B:0]   i_rs1,
   input wire [B:0]   i_imm,
   output wire [B:0]  o_q,
   //External
   output wire [31:0] o_dbus_adr,
   //Extension
   output wire [31:0] o_ext_rs1);
   wire clk = i_clk;
\TLV
   // Connect Verilog inputs:
   |default
      @0
         $cnt0        = *i_cnt0;
         $cnt1        = *i_cnt1;
         $cnt_done    = *i_cnt_done;
         $en          = *i_en;
         $init        = *i_init;
         $mdu_op      = *i_mdu_op;
         $rs1_en      = *i_rs1_en;
         $imm_en      = *i_imm_en;
         $clr_lsb_in  = *i_clr_lsb;
         $shift_op    = *i_shift_op;
         $right_shift_op = *i_right_shift_op;
         $shamt[2:0]  = *i_shamt;
         $sh_signed   = *i_sh_signed;
         $rs1[B:0]    = *i_rs1;
         $imm[B:0]    = *i_imm;
   m5+serv_bufreg(/top)
   // Connect Verilog outputs:
   |default
      @0
         m5_if_eq_block(m5_cond_w_eq_1, 1, ['
         *o_lsb = $lsb_out;
         *o_q = $qq_out;
         '])
         // W=4: o_lsb and o_q are driven from \SV_plus within macro.
         *o_dbus_adr = {$data[31 : 2], 2'b00};
         *o_ext_rs1  = $data;
\SV
endmodule
