module miter (
  input  [  1:0] \__pi_i_op_b ,
  input  [  0:0] \__pi_i_sub ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  1:0] \__po_add_b__gold ,
  output [  1:0] \__po_add_b__gate
);
  \gold.serv_alu.add_b gold (
    .\__pi_i_op_b (\__pi_i_op_b ),
    .\__pi_i_sub (\__pi_i_sub ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_add_b (\__po_add_b__gold )
  );
  \gate.serv_alu.add_b gate (
    .\__pi_i_op_b (\__pi_i_op_b ),
    .\__pi_i_sub (\__pi_i_sub ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_add_b (\__po_add_b__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(2, "assume") \__pi_i_op_b__assume (\__pi_i_op_b );
  miter_def_prop #(1, "assume") \__pi_i_sub__assume (\__pi_i_sub );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(2, "assert") \__po_add_b__assert (\__po_add_b__gold , \__po_add_b__gate );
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
  miter_def_prop #(2, "cover") \__po_add_b__gold_cover (\__po_add_b__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(2, "cover") \__po_add_b__gate_cover (\__po_add_b__gate );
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
module \gold.serv_alu.add_b (
  input  [  1:0] \__pi_i_op_b ,
  input  [  0:0] \__pi_i_sub ,
  output [  1:0] \__po_add_b
);
endmodule
module \gate.serv_alu.add_b (
  input  [  1:0] \__pi_i_op_b ,
  input  [  0:0] \__pi_i_sub ,
  output [  1:0] \__po_add_b
);
endmodule
