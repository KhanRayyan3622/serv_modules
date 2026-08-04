module miter (
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i21 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i8 ,
  input  [  0:0] \__pi_i_ctrl__0 ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  0:0] \__po_o_imm__1__gold ,
  output [  0:0] \__po_o_imm__1__gate
);
  \gold.serv_immdec.o_imm.1 gold (
    .\__pi_gen_immdec_w_eq_4.i21 (\__pi_gen_immdec_w_eq_4.i21 ),
    .\__pi_gen_immdec_w_eq_4.i8 (\__pi_gen_immdec_w_eq_4.i8 ),
    .\__pi_i_ctrl__0 (\__pi_i_ctrl__0 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_o_imm__1 (\__po_o_imm__1__gold )
  );
  \gate.serv_immdec.o_imm.1 gate (
    .\__pi_gen_immdec_w_eq_4.i21 (\__pi_gen_immdec_w_eq_4.i21 ),
    .\__pi_gen_immdec_w_eq_4.i8 (\__pi_gen_immdec_w_eq_4.i8 ),
    .\__pi_i_ctrl__0 (\__pi_i_ctrl__0 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_o_imm__1 (\__po_o_imm__1__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_4.i21__assume (\__pi_gen_immdec_w_eq_4.i21 );
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_4.i8__assume (\__pi_gen_immdec_w_eq_4.i8 );
  miter_def_prop #(1, "assume") \__pi_i_ctrl__0__assume (\__pi_i_ctrl__0 );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(1, "assert") \__po_o_imm__1__assert (\__po_o_imm__1__gold , \__po_o_imm__1__gate );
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
  miter_def_prop #(1, "cover") \__po_o_imm__1__gold_cover (\__po_o_imm__1__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(1, "cover") \__po_o_imm__1__gate_cover (\__po_o_imm__1__gate );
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
module \gold.serv_immdec.o_imm.1 (
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i21 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i8 ,
  input  [  0:0] \__pi_i_ctrl__0 ,
  output [  0:0] \__po_o_imm__1
);
endmodule
module \gate.serv_immdec.o_imm.1 (
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i21 ,
  input  [  0:0] \__pi_gen_immdec_w_eq_4.i8 ,
  input  [  0:0] \__pi_i_ctrl__0 ,
  output [  0:0] \__po_o_imm__1
);
endmodule
