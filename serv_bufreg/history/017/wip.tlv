\m5_TLV_version 1d: tl-x.org
\m5
   use(m5-1.0)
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
   |default
      @0
         // Clear LSB mask: bit 0 set when cnt0 & clr_lsb input, upper bits zero
         $clr_lsb[B:0] = {{B{1'b0}}, *i_cnt0 & *i_clr_lsb};

         // Adder: RS1 + IMM (masked) + carry register
         {$cy, $qq[B:0]} = {1'b0, (*i_rs1 & {W{*i_rs1_en}})} + {1'b0, (*i_imm & {W{*i_imm_en}} & ~ $clr_lsb)} + $cc_r;

         //Make sure carry is cleared before loading new data
         <<1$cc_r[B:0] = {{B{1'b0}}, $cy & *i_en};

         // if (W == 1)
         m5_if_eq_block(m5_cond_w_eq_1, 1, ['
         $data_hi_w1[29:0] = {*i_init ? $qq : {W{$data[31] & *i_sh_signed}}, $data[31 : 3]};
         $data_lo_w1[1:0] = {*i_init ? $qq : $data[2], $data[1]};
         <<1$data[31:0] = {*i_en ? $data_hi_w1 : $data[31 : 2],
                           (*i_init ? (*i_cnt0 | *i_cnt1) : *i_en) ? $data_lo_w1 : $data[1 : 0]};
         *o_lsb = (MDU & *i_mdu_op) ? 2'b00 : $data[1 : 0];
         *o_q = $data[0] & {W{*i_en}};
         '], ['
         // if (W == 4)
         <<1$lsb[1:0] = (*i_en & *i_cnt0) ? $qq[1 : 0] : $lsb;
         <<1$data[31:0] = *i_en ? {*i_init ? $qq : {W{*i_sh_signed & $data[31]}}, $data[31 : W]} : $data;
         <<1$data_tail[W-2:0] = *i_en ? $data[B : 1] & {B{ ~ *i_cnt_done}} : $data_tail;
         \SV_plus
            // shift_amount/muxdata/muxout: dynamic part-select unsupported on TLV pipesignals
            wire [2:0] shift_amount
              = ! i_shift_op ? 3'd3 :
                i_right_shift_op ? (3'd3 + {1'b0, i_shamt[1 : 0]}) :
                ({1'b0, ~ i_shamt[1 : 0]});
            wire [2\*W+B-2:0] muxdata = {$data[W + B - 1 : 0], $data_tail};
            wire [B:0]        muxout  = muxdata[{1'b0, shift_amount} +: W];
            assign *o_lsb = (MDU & i_mdu_op) ? 2'b00 : $lsb;
            assign *o_q = i_en ? muxout : {W{1'b0}};
         '])

         // Connect outputs
         *o_dbus_adr = {$data[31 : 2], 2'b00};
         *o_ext_rs1  = $data;
\SV
endmodule
