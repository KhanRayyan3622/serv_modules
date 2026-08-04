\m5_TLV_version 1d: tl-x.org
\m5
use(m5-1.0)
// Converted to TL-Verilog by Claude.

// The guts of module serv_ctrl.
// PC arithmetic unit for the SERV RISC-V core.
// Computes PC+4/PC+offset, new_pc selection, and manages the PC register (o_ibus_adr).
\TLV serv_ctrl(/_top)
   |default
      @0
         /*  If i_iscomp=1: increment pc by 2 else increment pc by 4  */
         // relevant if (W == 1)
         $plus4_w_eq1[B : 0] = $iscomp ? $cnt1 : $cnt2;
         // relevant if (W == 4)
         $plus4_w_eq4[B : 0] = ($cnt0 | $cnt1) ? ($iscomp ? 2 : 4) : 0;
         $plus4[B : 0] = (W == 1) ? $plus4_w_eq1 : $plus4_w_eq4;

         {$pc_plus4_cy, $pc_plus4[B : 0]} = $pc + $plus4 + $pc_plus4_cy_r_w;

         // relevant if (|WITH_CSR) and (W == 1)
         $new_pc_csr_w1[B : 0] = $trap ? ($csr_pc & ! ($cnt0 || $cnt1)) : $jump ? $pc_plus_offset_aligned : $pc_plus4;
         // relevant if (|WITH_CSR) and (W == 4)
         $new_pc_csr_w4[B : 0] = $trap ? ($csr_pc & (($cnt0 || $cnt1) ? 4'b1100 : 4'b1111)) : $jump ? $pc_plus_offset_aligned : $pc_plus4;
         $new_pc[B : 0] = ( | WITH_CSR) ? ((W == 1) ? $new_pc_csr_w1 : $new_pc_csr_w4) : ($jump ? $pc_plus_offset_aligned : $pc_plus4);

         $offset_a[B : 0] = {W{$pc_rel}} & $pc;
         $offset_b[B : 0] = $utype ? ($imm & {W{$cnt12_to31}}) : $buf;
         {$pc_plus_offset_cy, $pc_plus_offset[B : 0]} = $offset_a + $offset_b + $pc_plus_offset_cy_r_w;

         m5_if_eq_block(m5_cond_w_gt_1, 0, ['
         $pc_plus_offset_aligned[B : 0] = $pc_plus_offset[0] & ! $cnt0;
         $pc_plus_offset_cy_r_w[B : 0] = $pc_plus_offset_cy_r;
         $pc_plus4_cy_r_w[B : 0] = $pc_plus4_cy_r;
         '], ['
         $pc_plus_offset_aligned[B : 0] = {$pc_plus_offset[B : 1], $pc_plus_offset[0] & ! $cnt0};
         $pc_plus_offset_cy_r_w[B : 0] = {{B{1'b0}}, $pc_plus_offset_cy_r};
         $pc_plus4_cy_r_w[B : 0] = {{B{1'b0}}, $pc_plus4_cy_r};
         '])

         <<1$pc_plus4_cy_r = $pc_en & $pc_plus4_cy;
         <<1$pc_plus_offset_cy_r = $pc_en & $pc_plus_offset_cy;
         \SV_plus
            initial o_ibus_adr = (RESET_STRATEGY == "NONE") ? RESET_PC : 'x;
            always @(posedge clk)
               o_ibus_adr <= (RESET_STRATEGY == "NONE") ?
                                ($pc_en ? {$new_pc, o_ibus_adr[31 : W]} : o_ibus_adr) :
                                (($pc_en | $reset) ? ($reset ? RESET_PC : {$new_pc, o_ibus_adr[31 : W]}) : o_ibus_adr);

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
   // Connect Verilog inputs:
   |default
      @0
         $reset = *i_rst;
         $pc[B : 0] = *o_ibus_adr[B : 0];
         $pc_en = *i_pc_en;
         $cnt12_to31 = *i_cnt12to31;
         $cnt0 = *i_cnt0;
         $cnt1 = *i_cnt1;
         $cnt2 = *i_cnt2;
         $jump = *i_jump;
         $jal_or_jalr = *i_jal_or_jalr;
         $utype = *i_utype;
         $pc_rel = *i_pc_rel;
         $trap = *i_trap;
         $iscomp = *i_iscomp;
         $imm[B : 0] = *i_imm;
         $buf[B : 0] = *i_buf;
         $csr_pc[B : 0] = *i_csr_pc;
   m5+serv_ctrl(/top)
   // Connect Verilog outputs:
   |default
      @0
         *o_bad_pc[B : 0] = $pc_plus_offset_aligned;
         *o_rd[B : 0] = ({W{$utype}} & $pc_plus_offset_aligned) | ($pc_plus4 & {W{$jal_or_jalr}});
\SV
endmodule
