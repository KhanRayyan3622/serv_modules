module miter (
  input  [  0:0] \__pi_i_cmp_sig ,
  input  [  0:0] \__pi_i_op_b__1 ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  0:0] \__po_op_b_sx__gold ,
  output [  0:0] \__po_op_b_sx__gate
);
  \gold.serv_alu.op_b_sx gold (
    .\__pi_i_cmp_sig (\__pi_i_cmp_sig ),
    .\__pi_i_op_b__1 (\__pi_i_op_b__1 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_op_b_sx (\__po_op_b_sx__gold )
  );
  \gate.serv_alu.op_b_sx gate (
    .\__pi_i_cmp_sig (\__pi_i_cmp_sig ),
    .\__pi_i_op_b__1 (\__pi_i_op_b__1 ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_op_b_sx (\__po_op_b_sx__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_i_cmp_sig__assume (\__pi_i_cmp_sig );
  miter_def_prop #(1, "assume") \__pi_i_op_b__1__assume (\__pi_i_op_b__1 );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(1, "assert") \__po_op_b_sx__assert (\__po_op_b_sx__gold , \__po_op_b_sx__gate );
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
  miter_def_prop #(1, "cover") \__po_op_b_sx__gold_cover (\__po_op_b_sx__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(1, "cover") \__po_op_b_sx__gate_cover (\__po_op_b_sx__gate );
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
module \gold.serv_alu.op_b_sx (
  input  [  0:0] \__pi_i_cmp_sig ,
  input  [  0:0] \__pi_i_op_b__1 ,
  output [  0:0] \__po_op_b_sx
);
endmodule
module \gate.serv_alu.op_b_sx (
  input  [  0:0] \__pi_i_cmp_sig ,
  input  [  0:0] \__pi_i_op_b__1 ,
  output [  0:0] \__po_op_b_sx
);
endmodule
