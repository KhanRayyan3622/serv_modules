module miter (
  input  [  0:0] \__pi_clk ,
  input  [  1:0] \__pi_i_bool_op ,
  input  [  0:0] \__pi_i_buf ,
  input  [  0:0] \__pi_i_cmp_eq ,
  input  [  0:0] \__pi_i_cmp_sig ,
  input  [  0:0] \__pi_i_cnt0 ,
  input  [  0:0] \__pi_i_en ,
  input  [  0:0] \__pi_i_op_b ,
  input  [  2:0] \__pi_i_rd_sel ,
  input  [  0:0] \__pi_i_rs1 ,
  input  [  0:0] \__pi_i_sub ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  0:0] \__mp_add_b__gold ,
  output [  0:0] \__mp_add_cy__gold ,
  output [  0:0] \__mp_add_cy_r__gold ,
  output [  0:0] \__mp_cmp_r__gold ,
  output [  0:0] \__mp_op_b_sx__gold ,
  output [  0:0] \__mp_result_add__gold ,
  output [  0:0] \__mp_result_bool__gold ,
  output [  0:0] \__mp_result_eq__gold ,
  output [  0:0] \__mp_result_lt__gold ,
  output [  0:0] \__mp_result_slt__gold ,
  output [  0:0] \__mp_rs1_sx__gold ,
  output [  0:0] \__mp_add_b__gate ,
  output [  0:0] \__mp_add_cy__gate ,
  output [  0:0] \__mp_add_cy_r__gate ,
  output [  0:0] \__mp_cmp_r__gate ,
  output [  0:0] \__mp_op_b_sx__gate ,
  output [  0:0] \__mp_result_add__gate ,
  output [  0:0] \__mp_result_bool__gate ,
  output [  0:0] \__mp_result_eq__gate ,
  output [  0:0] \__mp_result_lt__gate ,
  output [  0:0] \__mp_result_slt__gate ,
  output [  0:0] \__mp_rs1_sx__gate ,
  output [  0:0] \__po_o_cmp__gold ,
  output [  0:0] \__po_o_rd__gold ,
  output [  0:0] \__po_o_cmp__gate ,
  output [  0:0] \__po_o_rd__gate
);
  \gold.serv_alu gold (
    .\__pi_clk (\__pi_clk ),
    .\__pi_i_bool_op (\__pi_i_bool_op ),
    .\__pi_i_buf (\__pi_i_buf ),
    .\__pi_i_cmp_eq (\__pi_i_cmp_eq ),
    .\__pi_i_cmp_sig (\__pi_i_cmp_sig ),
    .\__pi_i_cnt0 (\__pi_i_cnt0 ),
    .\__pi_i_en (\__pi_i_en ),
    .\__pi_i_op_b (\__pi_i_op_b ),
    .\__pi_i_rd_sel (\__pi_i_rd_sel ),
    .\__pi_i_rs1 (\__pi_i_rs1 ),
    .\__pi_i_sub (\__pi_i_sub ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__mp_add_b (\__mp_add_b__gold ),
    .\__mp_add_cy (\__mp_add_cy__gold ),
    .\__mp_add_cy_r (\__mp_add_cy_r__gold ),
    .\__mp_cmp_r (\__mp_cmp_r__gold ),
    .\__mp_op_b_sx (\__mp_op_b_sx__gold ),
    .\__mp_result_add (\__mp_result_add__gold ),
    .\__mp_result_bool (\__mp_result_bool__gold ),
    .\__mp_result_eq (\__mp_result_eq__gold ),
    .\__mp_result_lt (\__mp_result_lt__gold ),
    .\__mp_result_slt (\__mp_result_slt__gold ),
    .\__mp_rs1_sx (\__mp_rs1_sx__gold ),
    .\__po_o_cmp (\__po_o_cmp__gold ),
    .\__po_o_rd (\__po_o_rd__gold )
  );
  \gate.serv_alu gate (
    .\__pi_clk (\__pi_clk ),
    .\__pi_i_bool_op (\__pi_i_bool_op ),
    .\__pi_i_buf (\__pi_i_buf ),
    .\__pi_i_cmp_eq (\__pi_i_cmp_eq ),
    .\__pi_i_cmp_sig (\__pi_i_cmp_sig ),
    .\__pi_i_cnt0 (\__pi_i_cnt0 ),
    .\__pi_i_en (\__pi_i_en ),
    .\__pi_i_op_b (\__pi_i_op_b ),
    .\__pi_i_rd_sel (\__pi_i_rd_sel ),
    .\__pi_i_rs1 (\__pi_i_rs1 ),
    .\__pi_i_sub (\__pi_i_sub ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__mp_add_b (\__mp_add_b__gate ),
    .\__mp_add_cy (\__mp_add_cy__gate ),
    .\__mp_add_cy_r (\__mp_add_cy_r__gate ),
    .\__mp_cmp_r (\__mp_cmp_r__gate ),
    .\__mp_op_b_sx (\__mp_op_b_sx__gate ),
    .\__mp_result_add (\__mp_result_add__gate ),
    .\__mp_result_bool (\__mp_result_bool__gate ),
    .\__mp_result_eq (\__mp_result_eq__gate ),
    .\__mp_result_lt (\__mp_result_lt__gate ),
    .\__mp_result_slt (\__mp_result_slt__gate ),
    .\__mp_rs1_sx (\__mp_rs1_sx__gate ),
    .\__po_o_cmp (\__po_o_cmp__gate ),
    .\__po_o_rd (\__po_o_rd__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_clk__assume (\__pi_clk );
  miter_def_prop #(2, "assume") \__pi_i_bool_op__assume (\__pi_i_bool_op );
  miter_def_prop #(1, "assume") \__pi_i_buf__assume (\__pi_i_buf );
  miter_def_prop #(1, "assume") \__pi_i_cmp_eq__assume (\__pi_i_cmp_eq );
  miter_def_prop #(1, "assume") \__pi_i_cmp_sig__assume (\__pi_i_cmp_sig );
  miter_def_prop #(1, "assume") \__pi_i_cnt0__assume (\__pi_i_cnt0 );
  miter_def_prop #(1, "assume") \__pi_i_en__assume (\__pi_i_en );
  miter_def_prop #(1, "assume") \__pi_i_op_b__assume (\__pi_i_op_b );
  miter_def_prop #(3, "assume") \__pi_i_rd_sel__assume (\__pi_i_rd_sel );
  miter_def_prop #(1, "assume") \__pi_i_rs1__assume (\__pi_i_rs1 );
  miter_def_prop #(1, "assume") \__pi_i_sub__assume (\__pi_i_sub );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
  miter_cmp_prop #(1, "assert") \__mp_add_b__assert (\__mp_add_b__gold , \__mp_add_b__gate );
  miter_cmp_prop #(1, "assert") \__mp_add_cy__assert (\__mp_add_cy__gold , \__mp_add_cy__gate );
  miter_cmp_prop #(1, "assert") \__mp_add_cy_r__assert (\__mp_add_cy_r__gold , \__mp_add_cy_r__gate );
  miter_cmp_prop #(1, "assert") \__mp_cmp_r__assert (\__mp_cmp_r__gold , \__mp_cmp_r__gate );
  miter_cmp_prop #(1, "assert") \__mp_op_b_sx__assert (\__mp_op_b_sx__gold , \__mp_op_b_sx__gate );
  miter_cmp_prop #(1, "assert") \__mp_result_add__assert (\__mp_result_add__gold , \__mp_result_add__gate );
  miter_cmp_prop #(1, "assert") \__mp_result_bool__assert (\__mp_result_bool__gold , \__mp_result_bool__gate );
  miter_cmp_prop #(1, "assert") \__mp_result_eq__assert (\__mp_result_eq__gold , \__mp_result_eq__gate );
  miter_cmp_prop #(1, "assert") \__mp_result_lt__assert (\__mp_result_lt__gold , \__mp_result_lt__gate );
  miter_cmp_prop #(1, "assert") \__mp_result_slt__assert (\__mp_result_slt__gold , \__mp_result_slt__gate );
  miter_cmp_prop #(1, "assert") \__mp_rs1_sx__assert (\__mp_rs1_sx__gold , \__mp_rs1_sx__gate );
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(1, "assert") \__po_o_cmp__assert (\__po_o_cmp__gold , \__po_o_cmp__gate );
  miter_cmp_prop #(1, "assert") \__po_o_rd__assert (\__po_o_rd__gold , \__po_o_rd__gate );
`endif
`ifdef COVER_DEF_CROSS_POINTS
  `ifdef DIRECT_CROSS_POINTS
  `else
  `endif
`endif
`ifdef COVER_DEF_GOLD_MATCH_POINTS
  miter_def_prop #(1, "cover") \__mp_add_b__gold_cover (\__mp_add_b__gold );
  miter_def_prop #(1, "cover") \__mp_add_cy__gold_cover (\__mp_add_cy__gold );
  miter_def_prop #(1, "cover") \__mp_add_cy_r__gold_cover (\__mp_add_cy_r__gold );
  miter_def_prop #(1, "cover") \__mp_cmp_r__gold_cover (\__mp_cmp_r__gold );
  miter_def_prop #(1, "cover") \__mp_op_b_sx__gold_cover (\__mp_op_b_sx__gold );
  miter_def_prop #(1, "cover") \__mp_result_add__gold_cover (\__mp_result_add__gold );
  miter_def_prop #(1, "cover") \__mp_result_bool__gold_cover (\__mp_result_bool__gold );
  miter_def_prop #(1, "cover") \__mp_result_eq__gold_cover (\__mp_result_eq__gold );
  miter_def_prop #(1, "cover") \__mp_result_lt__gold_cover (\__mp_result_lt__gold );
  miter_def_prop #(1, "cover") \__mp_result_slt__gold_cover (\__mp_result_slt__gold );
  miter_def_prop #(1, "cover") \__mp_rs1_sx__gold_cover (\__mp_rs1_sx__gold );
`endif
`ifdef COVER_DEF_GATE_MATCH_POINTS
  miter_def_prop #(1, "cover") \__mp_add_b__gate_cover (\__mp_add_b__gate );
  miter_def_prop #(1, "cover") \__mp_add_cy__gate_cover (\__mp_add_cy__gate );
  miter_def_prop #(1, "cover") \__mp_add_cy_r__gate_cover (\__mp_add_cy_r__gate );
  miter_def_prop #(1, "cover") \__mp_cmp_r__gate_cover (\__mp_cmp_r__gate );
  miter_def_prop #(1, "cover") \__mp_op_b_sx__gate_cover (\__mp_op_b_sx__gate );
  miter_def_prop #(1, "cover") \__mp_result_add__gate_cover (\__mp_result_add__gate );
  miter_def_prop #(1, "cover") \__mp_result_bool__gate_cover (\__mp_result_bool__gate );
  miter_def_prop #(1, "cover") \__mp_result_eq__gate_cover (\__mp_result_eq__gate );
  miter_def_prop #(1, "cover") \__mp_result_lt__gate_cover (\__mp_result_lt__gate );
  miter_def_prop #(1, "cover") \__mp_result_slt__gate_cover (\__mp_result_slt__gate );
  miter_def_prop #(1, "cover") \__mp_rs1_sx__gate_cover (\__mp_rs1_sx__gate );
`endif
`ifdef COVER_DEF_GOLD_OUTPUTS
  miter_def_prop #(1, "cover") \__po_o_cmp__gold_cover (\__po_o_cmp__gold );
  miter_def_prop #(1, "cover") \__po_o_rd__gold_cover (\__po_o_rd__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(1, "cover") \__po_o_cmp__gate_cover (\__po_o_cmp__gate );
  miter_def_prop #(1, "cover") \__po_o_rd__gate_cover (\__po_o_rd__gate );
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
module \gold.serv_alu (
  input  [  0:0] \__pi_clk ,
  input  [  1:0] \__pi_i_bool_op ,
  input  [  0:0] \__pi_i_buf ,
  input  [  0:0] \__pi_i_cmp_eq ,
  input  [  0:0] \__pi_i_cmp_sig ,
  input  [  0:0] \__pi_i_cnt0 ,
  input  [  0:0] \__pi_i_en ,
  input  [  0:0] \__pi_i_op_b ,
  input  [  2:0] \__pi_i_rd_sel ,
  input  [  0:0] \__pi_i_rs1 ,
  input  [  0:0] \__pi_i_sub ,
  output [  0:0] \__mp_add_b ,
  output [  0:0] \__mp_add_cy ,
  output [  0:0] \__mp_add_cy_r ,
  output [  0:0] \__mp_cmp_r ,
  output [  0:0] \__mp_op_b_sx ,
  output [  0:0] \__mp_result_add ,
  output [  0:0] \__mp_result_bool ,
  output [  0:0] \__mp_result_eq ,
  output [  0:0] \__mp_result_lt ,
  output [  0:0] \__mp_result_slt ,
  output [  0:0] \__mp_rs1_sx ,
  output [  0:0] \__po_o_cmp ,
  output [  0:0] \__po_o_rd
);
endmodule
module \gate.serv_alu (
  input  [  0:0] \__pi_clk ,
  input  [  1:0] \__pi_i_bool_op ,
  input  [  0:0] \__pi_i_buf ,
  input  [  0:0] \__pi_i_cmp_eq ,
  input  [  0:0] \__pi_i_cmp_sig ,
  input  [  0:0] \__pi_i_cnt0 ,
  input  [  0:0] \__pi_i_en ,
  input  [  0:0] \__pi_i_op_b ,
  input  [  2:0] \__pi_i_rd_sel ,
  input  [  0:0] \__pi_i_rs1 ,
  input  [  0:0] \__pi_i_sub ,
  output [  0:0] \__mp_add_b ,
  output [  0:0] \__mp_add_cy ,
  output [  0:0] \__mp_add_cy_r ,
  output [  0:0] \__mp_cmp_r ,
  output [  0:0] \__mp_op_b_sx ,
  output [  0:0] \__mp_result_add ,
  output [  0:0] \__mp_result_bool ,
  output [  0:0] \__mp_result_eq ,
  output [  0:0] \__mp_result_lt ,
  output [  0:0] \__mp_result_slt ,
  output [  0:0] \__mp_rs1_sx ,
  output [  0:0] \__po_o_cmp ,
  output [  0:0] \__po_o_rd
);
endmodule
