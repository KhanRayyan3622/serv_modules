module miter (
  input  [  1:0] \__pi_add_b ,
  input  [  1:0] \__pi_add_cy_r ,
  input  [  1:0] \__pi_i_rs1 ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  0:0] \__po_add_cy__gold ,
  output [  1:0] \__po_result_add__gold ,
  output [  0:0] \__po_add_cy__gate ,
  output [  1:0] \__po_result_add__gate
);
  \gold.serv_alu.add_cy gold (
    .\__pi_add_b (\__pi_add_b ),
    .\__pi_add_cy_r (\__pi_add_cy_r ),
    .\__pi_i_rs1 (\__pi_i_rs1 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_add_cy (\__po_add_cy__gold ),
    .\__po_result_add (\__po_result_add__gold )
  );
  \gate.serv_alu.add_cy gate (
    .\__pi_add_b (\__pi_add_b ),
    .\__pi_add_cy_r (\__pi_add_cy_r ),
    .\__pi_i_rs1 (\__pi_i_rs1 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_add_cy (\__po_add_cy__gate ),
    .\__po_result_add (\__po_result_add__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(2, "assume") \__pi_add_b__assume (\__pi_add_b );
  miter_def_prop #(2, "assume") \__pi_add_cy_r__assume (\__pi_add_cy_r );
  miter_def_prop #(2, "assume") \__pi_i_rs1__assume (\__pi_i_rs1 );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(1, "assert") \__po_add_cy__assert (\__po_add_cy__gold , \__po_add_cy__gate );
  miter_cmp_prop #(2, "assert") \__po_result_add__assert (\__po_result_add__gold , \__po_result_add__gate );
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
  miter_def_prop #(1, "cover") \__po_add_cy__gold_cover (\__po_add_cy__gold );
  miter_def_prop #(2, "cover") \__po_result_add__gold_cover (\__po_result_add__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(1, "cover") \__po_add_cy__gate_cover (\__po_add_cy__gate );
  miter_def_prop #(2, "cover") \__po_result_add__gate_cover (\__po_result_add__gate );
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
module \gold.serv_alu.add_cy (
  input  [  1:0] \__pi_add_b ,
  input  [  1:0] \__pi_add_cy_r ,
  input  [  1:0] \__pi_i_rs1 ,
  output [  0:0] \__po_add_cy ,
  output [  1:0] \__po_result_add
);
endmodule
module \gate.serv_alu.add_cy (
  input  [  1:0] \__pi_add_b ,
  input  [  1:0] \__pi_add_cy_r ,
  input  [  1:0] \__pi_i_rs1 ,
  output [  0:0] \__po_add_cy ,
  output [  1:0] \__po_result_add
);
endmodule
