module miter (
  input  [  0:0] \__pi_clk ,
  input  [  0:0] \__pi_i_en ,
  input  [  0:0] \__pi_o_cmp ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  0:0] \__po_cmp_r__gold ,
  output [  0:0] \__po_cmp_r__gate
);
  \gold.serv_alu.cmp_r gold (
    .\__pi_clk (\__pi_clk ),
    .\__pi_i_en (\__pi_i_en ),
    .\__pi_o_cmp (\__pi_o_cmp ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_cmp_r (\__po_cmp_r__gold )
  );
  \gate.serv_alu.cmp_r gate (
    .\__pi_clk (\__pi_clk ),
    .\__pi_i_en (\__pi_i_en ),
    .\__pi_o_cmp (\__pi_o_cmp ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_cmp_r (\__po_cmp_r__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_clk__assume (\__pi_clk );
  miter_def_prop #(1, "assume") \__pi_i_en__assume (\__pi_i_en );
  miter_def_prop #(1, "assume") \__pi_o_cmp__assume (\__pi_o_cmp );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(1, "assert") \__po_cmp_r__assert (\__po_cmp_r__gold , \__po_cmp_r__gate );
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
  miter_def_prop #(1, "cover") \__po_cmp_r__gold_cover (\__po_cmp_r__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(1, "cover") \__po_cmp_r__gate_cover (\__po_cmp_r__gate );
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
module \gold.serv_alu.cmp_r (
  input  [  0:0] \__pi_clk ,
  input  [  0:0] \__pi_i_en ,
  input  [  0:0] \__pi_o_cmp ,
  output [  0:0] \__po_cmp_r
);
endmodule
module \gate.serv_alu.cmp_r (
  input  [  0:0] \__pi_clk ,
  input  [  0:0] \__pi_i_en ,
  input  [  0:0] \__pi_o_cmp ,
  output [  0:0] \__po_cmp_r
);
endmodule
