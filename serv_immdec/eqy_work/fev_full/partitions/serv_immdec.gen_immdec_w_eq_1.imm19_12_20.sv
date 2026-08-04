module miter (
  input  [  0:0] \__pi_gen_immdec_w_eq_1.signbit ,
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_cnt_en ,
  input  [  0:0] \__pi_i_ctrl__3 ,
  input  [  0:0] \__pi_i_immdec_en__1 ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [  8:0] \__pi_i_wb_rdt__13_5 ,
  input  [  4:0] \__pi_o_rs1_addr ,
  input  [  0:0] \__pi_o_rs2_addr__0 ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  8:0] \__po_gen_immdec_w_eq_1.imm19_12_20__gold ,
  output [  8:0] \__po_gen_immdec_w_eq_1.imm19_12_20__gate
);
  \gold.serv_immdec.gen_immdec_w_eq_1.imm19_12_20 gold (
    .\__pi_gen_immdec_w_eq_1.signbit (\__pi_gen_immdec_w_eq_1.signbit ),
    .\__pi_i_clk (\__pi_i_clk ),
    .\__pi_i_cnt_en (\__pi_i_cnt_en ),
    .\__pi_i_ctrl__3 (\__pi_i_ctrl__3 ),
    .\__pi_i_immdec_en__1 (\__pi_i_immdec_en__1 ),
    .\__pi_i_wb_en (\__pi_i_wb_en ),
    .\__pi_i_wb_rdt__13_5 (\__pi_i_wb_rdt__13_5 ),
    .\__pi_o_rs1_addr (\__pi_o_rs1_addr ),
    .\__pi_o_rs2_addr__0 (\__pi_o_rs2_addr__0 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_gen_immdec_w_eq_1.imm19_12_20 (\__po_gen_immdec_w_eq_1.imm19_12_20__gold )
  );
  \gate.serv_immdec.gen_immdec_w_eq_1.imm19_12_20 gate (
    .\__pi_gen_immdec_w_eq_1.signbit (\__pi_gen_immdec_w_eq_1.signbit ),
    .\__pi_i_clk (\__pi_i_clk ),
    .\__pi_i_cnt_en (\__pi_i_cnt_en ),
    .\__pi_i_ctrl__3 (\__pi_i_ctrl__3 ),
    .\__pi_i_immdec_en__1 (\__pi_i_immdec_en__1 ),
    .\__pi_i_wb_en (\__pi_i_wb_en ),
    .\__pi_i_wb_rdt__13_5 (\__pi_i_wb_rdt__13_5 ),
    .\__pi_o_rs1_addr (\__pi_o_rs1_addr ),
    .\__pi_o_rs2_addr__0 (\__pi_o_rs2_addr__0 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_gen_immdec_w_eq_1.imm19_12_20 (\__po_gen_immdec_w_eq_1.imm19_12_20__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_1.signbit__assume (\__pi_gen_immdec_w_eq_1.signbit );
  miter_def_prop #(1, "assume") \__pi_i_clk__assume (\__pi_i_clk );
  miter_def_prop #(1, "assume") \__pi_i_cnt_en__assume (\__pi_i_cnt_en );
  miter_def_prop #(1, "assume") \__pi_i_ctrl__3__assume (\__pi_i_ctrl__3 );
  miter_def_prop #(1, "assume") \__pi_i_immdec_en__1__assume (\__pi_i_immdec_en__1 );
  miter_def_prop #(1, "assume") \__pi_i_wb_en__assume (\__pi_i_wb_en );
  miter_def_prop #(9, "assume") \__pi_i_wb_rdt__13_5__assume (\__pi_i_wb_rdt__13_5 );
  miter_def_prop #(5, "assume") \__pi_o_rs1_addr__assume (\__pi_o_rs1_addr );
  miter_def_prop #(1, "assume") \__pi_o_rs2_addr__0__assume (\__pi_o_rs2_addr__0 );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(9, "assert") \__po_gen_immdec_w_eq_1.imm19_12_20__assert (\__po_gen_immdec_w_eq_1.imm19_12_20__gold , \__po_gen_immdec_w_eq_1.imm19_12_20__gate );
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
  miter_def_prop #(9, "cover") \__po_gen_immdec_w_eq_1.imm19_12_20__gold_cover (\__po_gen_immdec_w_eq_1.imm19_12_20__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(9, "cover") \__po_gen_immdec_w_eq_1.imm19_12_20__gate_cover (\__po_gen_immdec_w_eq_1.imm19_12_20__gate );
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
module \gold.serv_immdec.gen_immdec_w_eq_1.imm19_12_20 (
  input  [  0:0] \__pi_gen_immdec_w_eq_1.signbit ,
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_cnt_en ,
  input  [  0:0] \__pi_i_ctrl__3 ,
  input  [  0:0] \__pi_i_immdec_en__1 ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [  8:0] \__pi_i_wb_rdt__13_5 ,
  input  [  4:0] \__pi_o_rs1_addr ,
  input  [  0:0] \__pi_o_rs2_addr__0 ,
  output [  8:0] \__po_gen_immdec_w_eq_1.imm19_12_20
);
endmodule
module \gate.serv_immdec.gen_immdec_w_eq_1.imm19_12_20 (
  input  [  0:0] \__pi_gen_immdec_w_eq_1.signbit ,
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_cnt_en ,
  input  [  0:0] \__pi_i_ctrl__3 ,
  input  [  0:0] \__pi_i_immdec_en__1 ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [  8:0] \__pi_i_wb_rdt__13_5 ,
  input  [  4:0] \__pi_o_rs1_addr ,
  input  [  0:0] \__pi_o_rs2_addr__0 ,
  output [  8:0] \__po_gen_immdec_w_eq_1.imm19_12_20
);
endmodule
