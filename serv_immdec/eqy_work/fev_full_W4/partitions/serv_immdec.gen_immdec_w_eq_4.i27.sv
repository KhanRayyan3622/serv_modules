module miter (
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i20 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i7 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.signbit ,
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_cnt_en ,
  input  [  1:0] \__pi_i_ctrl__2_1 ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [  0:0] \__pi_i_wb_rdt__20 ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  0:0] \__po_gen_immdec_w_eq_4.i27__gold ,
  output [  0:0] \__po_gen_immdec_w_eq_4.i27__gate
);
  \gold.serv_immdec.gen_immdec_w_eq_4.i27 gold (
    .\__pi_gen_immdec_w_eq_4.i20 (\__pi_gen_immdec_w_eq_4.i20 ),
    .\__pi_gen_immdec_w_eq_4.i7 (\__pi_gen_immdec_w_eq_4.i7 ),
    .\__pi_gen_immdec_w_eq_4.signbit (\__pi_gen_immdec_w_eq_4.signbit ),
    .\__pi_i_clk (\__pi_i_clk ),
    .\__pi_i_cnt_en (\__pi_i_cnt_en ),
    .\__pi_i_ctrl__2_1 (\__pi_i_ctrl__2_1 ),
    .\__pi_i_wb_en (\__pi_i_wb_en ),
    .\__pi_i_wb_rdt__20 (\__pi_i_wb_rdt__20 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_gen_immdec_w_eq_4.i27 (\__po_gen_immdec_w_eq_4.i27__gold )
  );
  \gate.serv_immdec.gen_immdec_w_eq_4.i27 gate (
    .\__pi_gen_immdec_w_eq_4.i20 (\__pi_gen_immdec_w_eq_4.i20 ),
    .\__pi_gen_immdec_w_eq_4.i7 (\__pi_gen_immdec_w_eq_4.i7 ),
    .\__pi_gen_immdec_w_eq_4.signbit (\__pi_gen_immdec_w_eq_4.signbit ),
    .\__pi_i_clk (\__pi_i_clk ),
    .\__pi_i_cnt_en (\__pi_i_cnt_en ),
    .\__pi_i_ctrl__2_1 (\__pi_i_ctrl__2_1 ),
    .\__pi_i_wb_en (\__pi_i_wb_en ),
    .\__pi_i_wb_rdt__20 (\__pi_i_wb_rdt__20 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_gen_immdec_w_eq_4.i27 (\__po_gen_immdec_w_eq_4.i27__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_4.i20__assume (\__pi_gen_immdec_w_eq_4.i20 );
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_4.i7__assume (\__pi_gen_immdec_w_eq_4.i7 );
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_4.signbit__assume (\__pi_gen_immdec_w_eq_4.signbit );
  miter_def_prop #(1, "assume") \__pi_i_clk__assume (\__pi_i_clk );
  miter_def_prop #(1, "assume") \__pi_i_cnt_en__assume (\__pi_i_cnt_en );
  miter_def_prop #(2, "assume") \__pi_i_ctrl__2_1__assume (\__pi_i_ctrl__2_1 );
  miter_def_prop #(1, "assume") \__pi_i_wb_en__assume (\__pi_i_wb_en );
  miter_def_prop #(1, "assume") \__pi_i_wb_rdt__20__assume (\__pi_i_wb_rdt__20 );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(1, "assert") \__po_gen_immdec_w_eq_4.i27__assert (\__po_gen_immdec_w_eq_4.i27__gold , \__po_gen_immdec_w_eq_4.i27__gate );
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
  miter_def_prop #(1, "cover") \__po_gen_immdec_w_eq_4.i27__gold_cover (\__po_gen_immdec_w_eq_4.i27__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(1, "cover") \__po_gen_immdec_w_eq_4.i27__gate_cover (\__po_gen_immdec_w_eq_4.i27__gate );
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
module \gold.serv_immdec.gen_immdec_w_eq_4.i27 (
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i20 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i7 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.signbit ,
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_cnt_en ,
  input  [  1:0] \__pi_i_ctrl__2_1 ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [  0:0] \__pi_i_wb_rdt__20 ,
  output [  0:0] \__po_gen_immdec_w_eq_4.i27
);
endmodule
module \gate.serv_immdec.gen_immdec_w_eq_4.i27 (
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i20 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i7 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.signbit ,
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_cnt_en ,
  input  [  1:0] \__pi_i_ctrl__2_1 ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [  0:0] \__pi_i_wb_rdt__20 ,
  output [  0:0] \__po_gen_immdec_w_eq_4.i27
);
endmodule
