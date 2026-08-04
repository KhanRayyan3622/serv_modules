module miter (
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i10 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i23 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.signbit ,
  input  [  0:0] \__pi_i_cnt_done ,
  input  [  0:0] \__pi_i_ctrl__0 ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  0:0] \__po_o_imm__3__gold ,
  output [  0:0] \__po_o_imm__3__gate
);
  \gold.serv_immdec.o_imm.3 gold (
    .\__pi_gen_immdec_w_eq_4.i10 (\__pi_gen_immdec_w_eq_4.i10 ),
    .\__pi_gen_immdec_w_eq_4.i23 (\__pi_gen_immdec_w_eq_4.i23 ),
    .\__pi_gen_immdec_w_eq_4.signbit (\__pi_gen_immdec_w_eq_4.signbit ),
    .\__pi_i_cnt_done (\__pi_i_cnt_done ),
    .\__pi_i_ctrl__0 (\__pi_i_ctrl__0 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_o_imm__3 (\__po_o_imm__3__gold )
  );
  \gate.serv_immdec.o_imm.3 gate (
    .\__pi_gen_immdec_w_eq_4.i10 (\__pi_gen_immdec_w_eq_4.i10 ),
    .\__pi_gen_immdec_w_eq_4.i23 (\__pi_gen_immdec_w_eq_4.i23 ),
    .\__pi_gen_immdec_w_eq_4.signbit (\__pi_gen_immdec_w_eq_4.signbit ),
    .\__pi_i_cnt_done (\__pi_i_cnt_done ),
    .\__pi_i_ctrl__0 (\__pi_i_ctrl__0 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_o_imm__3 (\__po_o_imm__3__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_4.i10__assume (\__pi_gen_immdec_w_eq_4.i10 );
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_4.i23__assume (\__pi_gen_immdec_w_eq_4.i23 );
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_4.signbit__assume (\__pi_gen_immdec_w_eq_4.signbit );
  miter_def_prop #(1, "assume") \__pi_i_cnt_done__assume (\__pi_i_cnt_done );
  miter_def_prop #(1, "assume") \__pi_i_ctrl__0__assume (\__pi_i_ctrl__0 );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(1, "assert") \__po_o_imm__3__assert (\__po_o_imm__3__gold , \__po_o_imm__3__gate );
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
  miter_def_prop #(1, "cover") \__po_o_imm__3__gold_cover (\__po_o_imm__3__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(1, "cover") \__po_o_imm__3__gate_cover (\__po_o_imm__3__gate );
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
module \gold.serv_immdec.o_imm.3 (
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i10 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i23 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.signbit ,
  input  [  0:0] \__pi_i_cnt_done ,
  input  [  0:0] \__pi_i_ctrl__0 ,
  output [  0:0] \__po_o_imm__3
);
endmodule
module \gate.serv_immdec.o_imm.3 (
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i10 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i23 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.signbit ,
  input  [  0:0] \__pi_i_cnt_done ,
  input  [  0:0] \__pi_i_ctrl__0 ,
  output [  0:0] \__po_o_imm__3
);
endmodule
