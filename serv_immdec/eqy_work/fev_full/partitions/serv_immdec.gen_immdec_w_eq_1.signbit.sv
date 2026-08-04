module miter (
  input  [  0:0] \__pi_gen_immdec_w_eq_1.imm31 ,
  input  [  0:0] \__pi_i_csr_imm_en ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  0:0] \__po_gen_immdec_w_eq_1.signbit__gold ,
  output [  0:0] \__po_gen_immdec_w_eq_1.signbit__gate
);
  \gold.serv_immdec.gen_immdec_w_eq_1.signbit gold (
    .\__pi_gen_immdec_w_eq_1.imm31 (\__pi_gen_immdec_w_eq_1.imm31 ),
    .\__pi_i_csr_imm_en (\__pi_i_csr_imm_en ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_gen_immdec_w_eq_1.signbit (\__po_gen_immdec_w_eq_1.signbit__gold )
  );
  \gate.serv_immdec.gen_immdec_w_eq_1.signbit gate (
    .\__pi_gen_immdec_w_eq_1.imm31 (\__pi_gen_immdec_w_eq_1.imm31 ),
    .\__pi_i_csr_imm_en (\__pi_i_csr_imm_en ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_gen_immdec_w_eq_1.signbit (\__po_gen_immdec_w_eq_1.signbit__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_gen_immdec_w_eq_1.imm31__assume (\__pi_gen_immdec_w_eq_1.imm31 );
  miter_def_prop #(1, "assume") \__pi_i_csr_imm_en__assume (\__pi_i_csr_imm_en );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(1, "assert") \__po_gen_immdec_w_eq_1.signbit__assert (\__po_gen_immdec_w_eq_1.signbit__gold , \__po_gen_immdec_w_eq_1.signbit__gate );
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
  miter_def_prop #(1, "cover") \__po_gen_immdec_w_eq_1.signbit__gold_cover (\__po_gen_immdec_w_eq_1.signbit__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(1, "cover") \__po_gen_immdec_w_eq_1.signbit__gate_cover (\__po_gen_immdec_w_eq_1.signbit__gate );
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
module \gold.serv_immdec.gen_immdec_w_eq_1.signbit (
  input  [  0:0] \__pi_gen_immdec_w_eq_1.imm31 ,
  input  [  0:0] \__pi_i_csr_imm_en ,
  output [  0:0] \__po_gen_immdec_w_eq_1.signbit
);
endmodule
module \gate.serv_immdec.gen_immdec_w_eq_1.signbit (
  input  [  0:0] \__pi_gen_immdec_w_eq_1.imm31 ,
  input  [  0:0] \__pi_i_csr_imm_en ,
  output [  0:0] \__po_gen_immdec_w_eq_1.signbit
);
endmodule
