\m5_TLV_version 1d: tl-x.org
\m5
use(m5-1.0)
\SV
`default_nettype none
module serv_ctrl
  #(parameter RESET_STRATEGY = "MINI",
    parameter RESET_PC = 32'd0,
    parameter WITH_CSR = 1,
    parameter W = 1,
    parameter B = W-1
  )
  (
   input wire              clk,
   input wire              i_rst,
   //State
   input wire              i_pc_en,
   input wire              i_cnt12to31,
   input wire              i_cnt0,
   input wire              i_cnt1,
   input wire              i_cnt2,
   //Control
   input wire              i_jump,
   input wire              i_jal_or_jalr,
   input wire              i_utype,
   input wire              i_pc_rel,
   input wire              i_trap,
   input wire              i_iscomp,
   //Data
   input wire [B:0] i_imm,
   input wire [B:0] i_buf,
   input wire [B:0] i_csr_pc,
   output wire [B:0] o_rd,
   output wire [B:0] o_bad_pc,
   //External
   output reg [31:0] o_ibus_adr);
\TLV
   |default
      @0
         $reset = *i_rst;
         $pc[B : 0] = *o_ibus_adr[B : 0];

         /*  If i_iscomp=1: increment pc by 2 else increment pc by 4  */
         // relevant if (W == 1)
         $plus4_w_eq1[B : 0] = *i_iscomp ? *i_cnt1 : *i_cnt2;
         // relevant if (W == 4)
         $plus4_w_eq4[B : 0] = (*i_cnt0 | *i_cnt1) ? (*i_iscomp ? 2 : 4) : 0;
         $plus4[B : 0] = (W == 1) ? $plus4_w_eq1 : $plus4_w_eq4;

         *o_bad_pc[B : 0] = $pc_plus_offset_aligned;

         {$pc_plus4_cy, $pc_plus4[B : 0]} = $pc + $plus4 + $pc_plus4_cy_r_w;

         // relevant if (|WITH_CSR) and (W == 1)
         $new_pc_csr_w1[B : 0] = *i_trap ? (*i_csr_pc & ! (*i_cnt0 || *i_cnt1)) : *i_jump ? $pc_plus_offset_aligned : $pc_plus4;
         // relevant if (|WITH_CSR) and (W == 4)
         $new_pc_csr_w4[B : 0] = *i_trap ? (*i_csr_pc & ((*i_cnt0 || *i_cnt1) ? 4'b1100 : 4'b1111)) : *i_jump ? $pc_plus_offset_aligned : $pc_plus4;
         $new_pc[B : 0] = ( | WITH_CSR) ? ((W == 1) ? $new_pc_csr_w1 : $new_pc_csr_w4) : (*i_jump ? $pc_plus_offset_aligned : $pc_plus4);
         *o_rd[B : 0] = ({W{*i_utype}} & $pc_plus_offset_aligned) | ($pc_plus4 & {W{*i_jal_or_jalr}});

         $offset_a[B : 0] = {W{*i_pc_rel}} & $pc;
         $offset_b[B : 0] = *i_utype ? (*i_imm & {W{*i_cnt12to31}}) : *i_buf;
         {$pc_plus_offset_cy, $pc_plus_offset[B : 0]} = $offset_a + $offset_b + $pc_plus_offset_cy_r_w;

         m5_if_eq_block(m5_cond_w_gt_1, 0, ['
         $pc_plus_offset_aligned[B : 0] = $pc_plus_offset[0] & ! *i_cnt0;
         $pc_plus_offset_cy_r_w[B : 0] = $pc_plus_offset_cy_r;
         $pc_plus4_cy_r_w[B : 0] = $pc_plus4_cy_r;
         '], ['
         $pc_plus_offset_aligned[B : 0] = {$pc_plus_offset[B : 1], $pc_plus_offset[0] & ! *i_cnt0};
         $pc_plus_offset_cy_r_w[B : 0] = {{B{1'b0}}, $pc_plus_offset_cy_r};
         $pc_plus4_cy_r_w[B : 0] = {{B{1'b0}}, $pc_plus4_cy_r};
         '])

         <<1$pc_plus4_cy_r = *i_pc_en & $pc_plus4_cy;
         <<1$pc_plus_offset_cy_r = *i_pc_en & $pc_plus_offset_cy;
         \SV_plus
            initial o_ibus_adr = (RESET_STRATEGY == "NONE") ? RESET_PC : 'x;
            always @(posedge clk)
               o_ibus_adr <= (RESET_STRATEGY == "NONE") ?
                                (*i_pc_en ? {$new_pc, o_ibus_adr[31 : W]} : o_ibus_adr) :
                                ((*i_pc_en | $reset) ? ($reset ? RESET_PC : {$new_pc, o_ibus_adr[31 : W]}) : o_ibus_adr);
\SV
endmodule
