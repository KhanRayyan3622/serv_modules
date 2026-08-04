module miter (
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [  4:0] \__pi_i_wb_rdt__17_13 ,
  input  [  4:0] \__pi_o_rs2_addr ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  4:0] \__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gold ,
  output [  4:0] \__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gate
);
  \gold.serv_immdec.gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr gold (
    .\__pi_i_clk (\__pi_i_clk ),
    .\__pi_i_wb_en (\__pi_i_wb_en ),
    .\__pi_i_wb_rdt__17_13 (\__pi_i_wb_rdt__17_13 ),
    .\__pi_o_rs2_addr (\__pi_o_rs2_addr ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr (\__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gold )
  );
  \gate.serv_immdec.gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr gate (
    .\__pi_i_clk (\__pi_i_clk ),
    .\__pi_i_wb_en (\__pi_i_wb_en ),
    .\__pi_i_wb_rdt__17_13 (\__pi_i_wb_rdt__17_13 ),
    .\__pi_o_rs2_addr (\__pi_o_rs2_addr ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr (\__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_i_clk__assume (\__pi_i_clk );
  miter_def_prop #(1, "assume") \__pi_i_wb_en__assume (\__pi_i_wb_en );
  miter_def_prop #(5, "assume") \__pi_i_wb_rdt__17_13__assume (\__pi_i_wb_rdt__17_13 );
  miter_def_prop #(5, "assume") \__pi_o_rs2_addr__assume (\__pi_o_rs2_addr );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(5, "assert") \__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__assert (\__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gold , \__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gate );
`endif
`ifdef COVER_DEF_CROSS_POINTS
  `ifdef DIRECT_CROSS_POINTS
  `else
  `endif
`endif
`ifdef COVER_DEF_GOLD_MATCH_POINTS
`endif
`ifdef COVER_DEF_GATE_MATCH_POINTS
`endif
`ifdef COVER_DEF_GOLD_OUTPUTS
  miter_def_prop #(5, "cover") \__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gold_cover (\__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(5, "cover") \__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gate_cover (\__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr__gate );
`endif
endmodule
module miter_cmp_prop #(parameter WIDTH=1, parameter TYPE="assert") (input [WIDTH-1:0] in_gold, in_gate);
  reg okay;
  integer i;
  always @* begin
    okay = 1;
    for (i = 0; i < WIDTH; i = i+1)
      okay = okay && (in_gold[i] === 1'bx || in_gold[i] === in_gate[i]);
  end
  generate
    if (TYPE == "assert") always @* assert(okay);
    if (TYPE == "assume") always @* assume(okay);
    if (TYPE == "cover")  always @* cover(okay);
  endgenerate
endmodule
module miter_def_prop #(parameter WIDTH=1, parameter TYPE="assert") (input [WIDTH-1:0] in);
  wire okay = ^in !== 1'bx;
  generate
    if (TYPE == "assert") always @* assert(okay);
    if (TYPE == "assume") always @* assume(okay);
    if (TYPE == "cover")  always @* cover(okay);
  endgenerate
endmodule
module \gold.serv_immdec.gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr (
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [  4:0] \__pi_i_wb_rdt__17_13 ,
  input  [  4:0] \__pi_o_rs2_addr ,
  output [  4:0] \__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr
);
endmodule
module \gate.serv_immdec.gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr (
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [  4:0] \__pi_i_wb_rdt__17_13 ,
  input  [  4:0] \__pi_o_rs2_addr ,
  output [  4:0] \__po_gen_immdec_w_eq_1.gen_separate_imm_regs.rs2_addr
);
endmodule
