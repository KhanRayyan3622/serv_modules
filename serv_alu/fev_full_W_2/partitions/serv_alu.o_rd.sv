module miter (
  input  [  1:0] \__pi_i_buf ,
  input  [  2:0] \__pi_i_rd_sel ,
  input  [  1:0] \__pi_result_add ,
  input  [  1:0] \__pi_result_bool ,
  input  [  0:0] \__pi_result_slt ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  1:0] \__po_o_rd__gold ,
  output [  1:0] \__po_o_rd__gate
);
  \gold.serv_alu.o_rd gold (
    .\__pi_i_buf (\__pi_i_buf ),
    .\__pi_i_rd_sel (\__pi_i_rd_sel ),
    .\__pi_result_add (\__pi_result_add ),
    .\__pi_result_bool (\__pi_result_bool ),
    .\__pi_result_slt (\__pi_result_slt ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_o_rd (\__po_o_rd__gold )
  );
  \gate.serv_alu.o_rd gate (
    .\__pi_i_buf (\__pi_i_buf ),
    .\__pi_i_rd_sel (\__pi_i_rd_sel ),
    .\__pi_result_add (\__pi_result_add ),
    .\__pi_result_bool (\__pi_result_bool ),
    .\__pi_result_slt (\__pi_result_slt ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__po_o_rd (\__po_o_rd__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(2, "assume") \__pi_i_buf__assume (\__pi_i_buf );
  miter_def_prop #(3, "assume") \__pi_i_rd_sel__assume (\__pi_i_rd_sel );
  miter_def_prop #(2, "assume") \__pi_result_add__assume (\__pi_result_add );
  miter_def_prop #(2, "assume") \__pi_result_bool__assume (\__pi_result_bool );
  miter_def_prop #(1, "assume") \__pi_result_slt__assume (\__pi_result_slt );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(2, "assert") \__po_o_rd__assert (\__po_o_rd__gold , \__po_o_rd__gate );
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
  miter_def_prop #(2, "cover") \__po_o_rd__gold_cover (\__po_o_rd__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(2, "cover") \__po_o_rd__gate_cover (\__po_o_rd__gate );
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
module \gold.serv_alu.o_rd (
  input  [  1:0] \__pi_i_buf ,
  input  [  2:0] \__pi_i_rd_sel ,
  input  [  1:0] \__pi_result_add ,
  input  [  1:0] \__pi_result_bool ,
  input  [  0:0] \__pi_result_slt ,
  output [  1:0] \__po_o_rd
);
endmodule
module \gate.serv_alu.o_rd (
  input  [  1:0] \__pi_i_buf ,
  input  [  2:0] \__pi_i_rd_sel ,
  input  [  1:0] \__pi_result_add ,
  input  [  1:0] \__pi_result_bool ,
  input  [  0:0] \__pi_result_slt ,
  output [  1:0] \__po_o_rd
);
endmodule
