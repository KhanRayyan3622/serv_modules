module miter (
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_cnt_done ,
  input  [  0:0] \__pi_i_cnt_en ,
  input  [  0:0] \__pi_i_csr_imm_en ,
  input  [  3:0] \__pi_i_ctrl ,
  input  [  3:0] \__pi_i_immdec_en ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [ 24:0] \__pi_i_wb_rdt ,
`ifdef DIRECT_CROSS_POINTS
`else
`endif
  output [  0:0] \__mp_gen_immdec_w_eq_4.i10__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i11__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i12__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i13__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i14__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i15__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i16__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i17__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i18__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i19__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i20__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i20_2__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i21__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i22__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i23__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i24__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i25__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i26__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i27__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i28__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i29__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i30__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i31__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i7__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i7_2__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i8__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i9__gold ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rd_addr__gold ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rs1_addr__gold ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rs2_addr__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.signbit__gold ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i10__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i11__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i12__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i13__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i14__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i15__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i16__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i17__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i18__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i19__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i20__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i20_2__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i21__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i22__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i23__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i24__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i25__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i26__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i27__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i28__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i29__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i30__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i31__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i7__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i7_2__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i8__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i9__gate ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rd_addr__gate ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rs1_addr__gate ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rs2_addr__gate ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.signbit__gate ,
  output [  3:0] \__po_o_csr_imm__gold ,
  output [  3:0] \__po_o_imm__gold ,
  output [  4:0] \__po_o_rd_addr__gold ,
  output [  4:0] \__po_o_rs1_addr__gold ,
  output [  4:0] \__po_o_rs2_addr__gold ,
  output [  3:0] \__po_o_csr_imm__gate ,
  output [  3:0] \__po_o_imm__gate ,
  output [  4:0] \__po_o_rd_addr__gate ,
  output [  4:0] \__po_o_rs1_addr__gate ,
  output [  4:0] \__po_o_rs2_addr__gate
);
  \gold.serv_immdec gold (
    .\__pi_i_clk (\__pi_i_clk ),
    .\__pi_i_cnt_done (\__pi_i_cnt_done ),
    .\__pi_i_cnt_en (\__pi_i_cnt_en ),
    .\__pi_i_csr_imm_en (\__pi_i_csr_imm_en ),
    .\__pi_i_ctrl (\__pi_i_ctrl ),
    .\__pi_i_immdec_en (\__pi_i_immdec_en ),
    .\__pi_i_wb_en (\__pi_i_wb_en ),
    .\__pi_i_wb_rdt (\__pi_i_wb_rdt ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__mp_gen_immdec_w_eq_4.i10 (\__mp_gen_immdec_w_eq_4.i10__gold ),
    .\__mp_gen_immdec_w_eq_4.i11 (\__mp_gen_immdec_w_eq_4.i11__gold ),
    .\__mp_gen_immdec_w_eq_4.i12 (\__mp_gen_immdec_w_eq_4.i12__gold ),
    .\__mp_gen_immdec_w_eq_4.i13 (\__mp_gen_immdec_w_eq_4.i13__gold ),
    .\__mp_gen_immdec_w_eq_4.i14 (\__mp_gen_immdec_w_eq_4.i14__gold ),
    .\__mp_gen_immdec_w_eq_4.i15 (\__mp_gen_immdec_w_eq_4.i15__gold ),
    .\__mp_gen_immdec_w_eq_4.i16 (\__mp_gen_immdec_w_eq_4.i16__gold ),
    .\__mp_gen_immdec_w_eq_4.i17 (\__mp_gen_immdec_w_eq_4.i17__gold ),
    .\__mp_gen_immdec_w_eq_4.i18 (\__mp_gen_immdec_w_eq_4.i18__gold ),
    .\__mp_gen_immdec_w_eq_4.i19 (\__mp_gen_immdec_w_eq_4.i19__gold ),
    .\__mp_gen_immdec_w_eq_4.i20 (\__mp_gen_immdec_w_eq_4.i20__gold ),
    .\__mp_gen_immdec_w_eq_4.i20_2 (\__mp_gen_immdec_w_eq_4.i20_2__gold ),
    .\__mp_gen_immdec_w_eq_4.i21 (\__mp_gen_immdec_w_eq_4.i21__gold ),
    .\__mp_gen_immdec_w_eq_4.i22 (\__mp_gen_immdec_w_eq_4.i22__gold ),
    .\__mp_gen_immdec_w_eq_4.i23 (\__mp_gen_immdec_w_eq_4.i23__gold ),
    .\__mp_gen_immdec_w_eq_4.i24 (\__mp_gen_immdec_w_eq_4.i24__gold ),
    .\__mp_gen_immdec_w_eq_4.i25 (\__mp_gen_immdec_w_eq_4.i25__gold ),
    .\__mp_gen_immdec_w_eq_4.i26 (\__mp_gen_immdec_w_eq_4.i26__gold ),
    .\__mp_gen_immdec_w_eq_4.i27 (\__mp_gen_immdec_w_eq_4.i27__gold ),
    .\__mp_gen_immdec_w_eq_4.i28 (\__mp_gen_immdec_w_eq_4.i28__gold ),
    .\__mp_gen_immdec_w_eq_4.i29 (\__mp_gen_immdec_w_eq_4.i29__gold ),
    .\__mp_gen_immdec_w_eq_4.i30 (\__mp_gen_immdec_w_eq_4.i30__gold ),
    .\__mp_gen_immdec_w_eq_4.i31 (\__mp_gen_immdec_w_eq_4.i31__gold ),
    .\__mp_gen_immdec_w_eq_4.i7 (\__mp_gen_immdec_w_eq_4.i7__gold ),
    .\__mp_gen_immdec_w_eq_4.i7_2 (\__mp_gen_immdec_w_eq_4.i7_2__gold ),
    .\__mp_gen_immdec_w_eq_4.i8 (\__mp_gen_immdec_w_eq_4.i8__gold ),
    .\__mp_gen_immdec_w_eq_4.i9 (\__mp_gen_immdec_w_eq_4.i9__gold ),
    .\__mp_gen_immdec_w_eq_4.rd_addr (\__mp_gen_immdec_w_eq_4.rd_addr__gold ),
    .\__mp_gen_immdec_w_eq_4.rs1_addr (\__mp_gen_immdec_w_eq_4.rs1_addr__gold ),
    .\__mp_gen_immdec_w_eq_4.rs2_addr (\__mp_gen_immdec_w_eq_4.rs2_addr__gold ),
    .\__mp_gen_immdec_w_eq_4.signbit (\__mp_gen_immdec_w_eq_4.signbit__gold ),
    .\__po_o_csr_imm (\__po_o_csr_imm__gold ),
    .\__po_o_imm (\__po_o_imm__gold ),
    .\__po_o_rd_addr (\__po_o_rd_addr__gold ),
    .\__po_o_rs1_addr (\__po_o_rs1_addr__gold ),
    .\__po_o_rs2_addr (\__po_o_rs2_addr__gold )
  );
  \gate.serv_immdec gate (
    .\__pi_i_clk (\__pi_i_clk ),
    .\__pi_i_cnt_done (\__pi_i_cnt_done ),
    .\__pi_i_cnt_en (\__pi_i_cnt_en ),
    .\__pi_i_csr_imm_en (\__pi_i_csr_imm_en ),
    .\__pi_i_ctrl (\__pi_i_ctrl ),
    .\__pi_i_immdec_en (\__pi_i_immdec_en ),
    .\__pi_i_wb_en (\__pi_i_wb_en ),
    .\__pi_i_wb_rdt (\__pi_i_wb_rdt ),
`ifdef DIRECT_CROSS_POINTS
`else
`endif
    .\__mp_gen_immdec_w_eq_4.i10 (\__mp_gen_immdec_w_eq_4.i10__gate ),
    .\__mp_gen_immdec_w_eq_4.i11 (\__mp_gen_immdec_w_eq_4.i11__gate ),
    .\__mp_gen_immdec_w_eq_4.i12 (\__mp_gen_immdec_w_eq_4.i12__gate ),
    .\__mp_gen_immdec_w_eq_4.i13 (\__mp_gen_immdec_w_eq_4.i13__gate ),
    .\__mp_gen_immdec_w_eq_4.i14 (\__mp_gen_immdec_w_eq_4.i14__gate ),
    .\__mp_gen_immdec_w_eq_4.i15 (\__mp_gen_immdec_w_eq_4.i15__gate ),
    .\__mp_gen_immdec_w_eq_4.i16 (\__mp_gen_immdec_w_eq_4.i16__gate ),
    .\__mp_gen_immdec_w_eq_4.i17 (\__mp_gen_immdec_w_eq_4.i17__gate ),
    .\__mp_gen_immdec_w_eq_4.i18 (\__mp_gen_immdec_w_eq_4.i18__gate ),
    .\__mp_gen_immdec_w_eq_4.i19 (\__mp_gen_immdec_w_eq_4.i19__gate ),
    .\__mp_gen_immdec_w_eq_4.i20 (\__mp_gen_immdec_w_eq_4.i20__gate ),
    .\__mp_gen_immdec_w_eq_4.i20_2 (\__mp_gen_immdec_w_eq_4.i20_2__gate ),
    .\__mp_gen_immdec_w_eq_4.i21 (\__mp_gen_immdec_w_eq_4.i21__gate ),
    .\__mp_gen_immdec_w_eq_4.i22 (\__mp_gen_immdec_w_eq_4.i22__gate ),
    .\__mp_gen_immdec_w_eq_4.i23 (\__mp_gen_immdec_w_eq_4.i23__gate ),
    .\__mp_gen_immdec_w_eq_4.i24 (\__mp_gen_immdec_w_eq_4.i24__gate ),
    .\__mp_gen_immdec_w_eq_4.i25 (\__mp_gen_immdec_w_eq_4.i25__gate ),
    .\__mp_gen_immdec_w_eq_4.i26 (\__mp_gen_immdec_w_eq_4.i26__gate ),
    .\__mp_gen_immdec_w_eq_4.i27 (\__mp_gen_immdec_w_eq_4.i27__gate ),
    .\__mp_gen_immdec_w_eq_4.i28 (\__mp_gen_immdec_w_eq_4.i28__gate ),
    .\__mp_gen_immdec_w_eq_4.i29 (\__mp_gen_immdec_w_eq_4.i29__gate ),
    .\__mp_gen_immdec_w_eq_4.i30 (\__mp_gen_immdec_w_eq_4.i30__gate ),
    .\__mp_gen_immdec_w_eq_4.i31 (\__mp_gen_immdec_w_eq_4.i31__gate ),
    .\__mp_gen_immdec_w_eq_4.i7 (\__mp_gen_immdec_w_eq_4.i7__gate ),
    .\__mp_gen_immdec_w_eq_4.i7_2 (\__mp_gen_immdec_w_eq_4.i7_2__gate ),
    .\__mp_gen_immdec_w_eq_4.i8 (\__mp_gen_immdec_w_eq_4.i8__gate ),
    .\__mp_gen_immdec_w_eq_4.i9 (\__mp_gen_immdec_w_eq_4.i9__gate ),
    .\__mp_gen_immdec_w_eq_4.rd_addr (\__mp_gen_immdec_w_eq_4.rd_addr__gate ),
    .\__mp_gen_immdec_w_eq_4.rs1_addr (\__mp_gen_immdec_w_eq_4.rs1_addr__gate ),
    .\__mp_gen_immdec_w_eq_4.rs2_addr (\__mp_gen_immdec_w_eq_4.rs2_addr__gate ),
    .\__mp_gen_immdec_w_eq_4.signbit (\__mp_gen_immdec_w_eq_4.signbit__gate ),
    .\__po_o_csr_imm (\__po_o_csr_imm__gate ),
    .\__po_o_imm (\__po_o_imm__gate ),
    .\__po_o_rd_addr (\__po_o_rd_addr__gate ),
    .\__po_o_rs1_addr (\__po_o_rs1_addr__gate ),
    .\__po_o_rs2_addr (\__po_o_rs2_addr__gate )
  );
`ifdef ASSUME_DEFINED_INPUTS
  miter_def_prop #(1, "assume") \__pi_i_clk__assume (\__pi_i_clk );
  miter_def_prop #(1, "assume") \__pi_i_cnt_done__assume (\__pi_i_cnt_done );
  miter_def_prop #(1, "assume") \__pi_i_cnt_en__assume (\__pi_i_cnt_en );
  miter_def_prop #(1, "assume") \__pi_i_csr_imm_en__assume (\__pi_i_csr_imm_en );
  miter_def_prop #(4, "assume") \__pi_i_ctrl__assume (\__pi_i_ctrl );
  miter_def_prop #(4, "assume") \__pi_i_immdec_en__assume (\__pi_i_immdec_en );
  miter_def_prop #(1, "assume") \__pi_i_wb_en__assume (\__pi_i_wb_en );
  miter_def_prop #(25, "assume") \__pi_i_wb_rdt__assume (\__pi_i_wb_rdt );
`endif
`ifndef DIRECT_CROSS_POINTS
`endif
`ifdef CHECK_MATCH_POINTS
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i10__assert (\__mp_gen_immdec_w_eq_4.i10__gold , \__mp_gen_immdec_w_eq_4.i10__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i11__assert (\__mp_gen_immdec_w_eq_4.i11__gold , \__mp_gen_immdec_w_eq_4.i11__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i12__assert (\__mp_gen_immdec_w_eq_4.i12__gold , \__mp_gen_immdec_w_eq_4.i12__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i13__assert (\__mp_gen_immdec_w_eq_4.i13__gold , \__mp_gen_immdec_w_eq_4.i13__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i14__assert (\__mp_gen_immdec_w_eq_4.i14__gold , \__mp_gen_immdec_w_eq_4.i14__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i15__assert (\__mp_gen_immdec_w_eq_4.i15__gold , \__mp_gen_immdec_w_eq_4.i15__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i16__assert (\__mp_gen_immdec_w_eq_4.i16__gold , \__mp_gen_immdec_w_eq_4.i16__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i17__assert (\__mp_gen_immdec_w_eq_4.i17__gold , \__mp_gen_immdec_w_eq_4.i17__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i18__assert (\__mp_gen_immdec_w_eq_4.i18__gold , \__mp_gen_immdec_w_eq_4.i18__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i19__assert (\__mp_gen_immdec_w_eq_4.i19__gold , \__mp_gen_immdec_w_eq_4.i19__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i20__assert (\__mp_gen_immdec_w_eq_4.i20__gold , \__mp_gen_immdec_w_eq_4.i20__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i20_2__assert (\__mp_gen_immdec_w_eq_4.i20_2__gold , \__mp_gen_immdec_w_eq_4.i20_2__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i21__assert (\__mp_gen_immdec_w_eq_4.i21__gold , \__mp_gen_immdec_w_eq_4.i21__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i22__assert (\__mp_gen_immdec_w_eq_4.i22__gold , \__mp_gen_immdec_w_eq_4.i22__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i23__assert (\__mp_gen_immdec_w_eq_4.i23__gold , \__mp_gen_immdec_w_eq_4.i23__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i24__assert (\__mp_gen_immdec_w_eq_4.i24__gold , \__mp_gen_immdec_w_eq_4.i24__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i25__assert (\__mp_gen_immdec_w_eq_4.i25__gold , \__mp_gen_immdec_w_eq_4.i25__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i26__assert (\__mp_gen_immdec_w_eq_4.i26__gold , \__mp_gen_immdec_w_eq_4.i26__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i27__assert (\__mp_gen_immdec_w_eq_4.i27__gold , \__mp_gen_immdec_w_eq_4.i27__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i28__assert (\__mp_gen_immdec_w_eq_4.i28__gold , \__mp_gen_immdec_w_eq_4.i28__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i29__assert (\__mp_gen_immdec_w_eq_4.i29__gold , \__mp_gen_immdec_w_eq_4.i29__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i30__assert (\__mp_gen_immdec_w_eq_4.i30__gold , \__mp_gen_immdec_w_eq_4.i30__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i31__assert (\__mp_gen_immdec_w_eq_4.i31__gold , \__mp_gen_immdec_w_eq_4.i31__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i7__assert (\__mp_gen_immdec_w_eq_4.i7__gold , \__mp_gen_immdec_w_eq_4.i7__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i7_2__assert (\__mp_gen_immdec_w_eq_4.i7_2__gold , \__mp_gen_immdec_w_eq_4.i7_2__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i8__assert (\__mp_gen_immdec_w_eq_4.i8__gold , \__mp_gen_immdec_w_eq_4.i8__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.i9__assert (\__mp_gen_immdec_w_eq_4.i9__gold , \__mp_gen_immdec_w_eq_4.i9__gate );
  miter_cmp_prop #(5, "assert") \__mp_gen_immdec_w_eq_4.rd_addr__assert (\__mp_gen_immdec_w_eq_4.rd_addr__gold , \__mp_gen_immdec_w_eq_4.rd_addr__gate );
  miter_cmp_prop #(5, "assert") \__mp_gen_immdec_w_eq_4.rs1_addr__assert (\__mp_gen_immdec_w_eq_4.rs1_addr__gold , \__mp_gen_immdec_w_eq_4.rs1_addr__gate );
  miter_cmp_prop #(5, "assert") \__mp_gen_immdec_w_eq_4.rs2_addr__assert (\__mp_gen_immdec_w_eq_4.rs2_addr__gold , \__mp_gen_immdec_w_eq_4.rs2_addr__gate );
  miter_cmp_prop #(1, "assert") \__mp_gen_immdec_w_eq_4.signbit__assert (\__mp_gen_immdec_w_eq_4.signbit__gold , \__mp_gen_immdec_w_eq_4.signbit__gate );
`endif
`ifdef CHECK_OUTPUTS
  miter_cmp_prop #(4, "assert") \__po_o_csr_imm__assert (\__po_o_csr_imm__gold , \__po_o_csr_imm__gate );
  miter_cmp_prop #(4, "assert") \__po_o_imm__assert (\__po_o_imm__gold , \__po_o_imm__gate );
  miter_cmp_prop #(5, "assert") \__po_o_rd_addr__assert (\__po_o_rd_addr__gold , \__po_o_rd_addr__gate );
  miter_cmp_prop #(5, "assert") \__po_o_rs1_addr__assert (\__po_o_rs1_addr__gold , \__po_o_rs1_addr__gate );
  miter_cmp_prop #(5, "assert") \__po_o_rs2_addr__assert (\__po_o_rs2_addr__gold , \__po_o_rs2_addr__gate );
`endif
`ifdef COVER_DEF_CROSS_POINTS
  `ifdef DIRECT_CROSS_POINTS
  `else
  `endif
`endif
`ifdef COVER_DEF_GOLD_MATCH_POINTS
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i10__gold_cover (\__mp_gen_immdec_w_eq_4.i10__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i11__gold_cover (\__mp_gen_immdec_w_eq_4.i11__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i12__gold_cover (\__mp_gen_immdec_w_eq_4.i12__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i13__gold_cover (\__mp_gen_immdec_w_eq_4.i13__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i14__gold_cover (\__mp_gen_immdec_w_eq_4.i14__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i15__gold_cover (\__mp_gen_immdec_w_eq_4.i15__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i16__gold_cover (\__mp_gen_immdec_w_eq_4.i16__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i17__gold_cover (\__mp_gen_immdec_w_eq_4.i17__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i18__gold_cover (\__mp_gen_immdec_w_eq_4.i18__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i19__gold_cover (\__mp_gen_immdec_w_eq_4.i19__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i20__gold_cover (\__mp_gen_immdec_w_eq_4.i20__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i20_2__gold_cover (\__mp_gen_immdec_w_eq_4.i20_2__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i21__gold_cover (\__mp_gen_immdec_w_eq_4.i21__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i22__gold_cover (\__mp_gen_immdec_w_eq_4.i22__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i23__gold_cover (\__mp_gen_immdec_w_eq_4.i23__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i24__gold_cover (\__mp_gen_immdec_w_eq_4.i24__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i25__gold_cover (\__mp_gen_immdec_w_eq_4.i25__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i26__gold_cover (\__mp_gen_immdec_w_eq_4.i26__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i27__gold_cover (\__mp_gen_immdec_w_eq_4.i27__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i28__gold_cover (\__mp_gen_immdec_w_eq_4.i28__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i29__gold_cover (\__mp_gen_immdec_w_eq_4.i29__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i30__gold_cover (\__mp_gen_immdec_w_eq_4.i30__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i31__gold_cover (\__mp_gen_immdec_w_eq_4.i31__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i7__gold_cover (\__mp_gen_immdec_w_eq_4.i7__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i7_2__gold_cover (\__mp_gen_immdec_w_eq_4.i7_2__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i8__gold_cover (\__mp_gen_immdec_w_eq_4.i8__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i9__gold_cover (\__mp_gen_immdec_w_eq_4.i9__gold );
  miter_def_prop #(5, "cover") \__mp_gen_immdec_w_eq_4.rd_addr__gold_cover (\__mp_gen_immdec_w_eq_4.rd_addr__gold );
  miter_def_prop #(5, "cover") \__mp_gen_immdec_w_eq_4.rs1_addr__gold_cover (\__mp_gen_immdec_w_eq_4.rs1_addr__gold );
  miter_def_prop #(5, "cover") \__mp_gen_immdec_w_eq_4.rs2_addr__gold_cover (\__mp_gen_immdec_w_eq_4.rs2_addr__gold );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.signbit__gold_cover (\__mp_gen_immdec_w_eq_4.signbit__gold );
`endif
`ifdef COVER_DEF_GATE_MATCH_POINTS
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i10__gate_cover (\__mp_gen_immdec_w_eq_4.i10__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i11__gate_cover (\__mp_gen_immdec_w_eq_4.i11__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i12__gate_cover (\__mp_gen_immdec_w_eq_4.i12__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i13__gate_cover (\__mp_gen_immdec_w_eq_4.i13__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i14__gate_cover (\__mp_gen_immdec_w_eq_4.i14__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i15__gate_cover (\__mp_gen_immdec_w_eq_4.i15__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i16__gate_cover (\__mp_gen_immdec_w_eq_4.i16__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i17__gate_cover (\__mp_gen_immdec_w_eq_4.i17__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i18__gate_cover (\__mp_gen_immdec_w_eq_4.i18__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i19__gate_cover (\__mp_gen_immdec_w_eq_4.i19__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i20__gate_cover (\__mp_gen_immdec_w_eq_4.i20__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i20_2__gate_cover (\__mp_gen_immdec_w_eq_4.i20_2__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i21__gate_cover (\__mp_gen_immdec_w_eq_4.i21__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i22__gate_cover (\__mp_gen_immdec_w_eq_4.i22__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i23__gate_cover (\__mp_gen_immdec_w_eq_4.i23__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i24__gate_cover (\__mp_gen_immdec_w_eq_4.i24__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i25__gate_cover (\__mp_gen_immdec_w_eq_4.i25__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i26__gate_cover (\__mp_gen_immdec_w_eq_4.i26__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i27__gate_cover (\__mp_gen_immdec_w_eq_4.i27__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i28__gate_cover (\__mp_gen_immdec_w_eq_4.i28__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i29__gate_cover (\__mp_gen_immdec_w_eq_4.i29__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i30__gate_cover (\__mp_gen_immdec_w_eq_4.i30__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i31__gate_cover (\__mp_gen_immdec_w_eq_4.i31__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i7__gate_cover (\__mp_gen_immdec_w_eq_4.i7__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i7_2__gate_cover (\__mp_gen_immdec_w_eq_4.i7_2__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i8__gate_cover (\__mp_gen_immdec_w_eq_4.i8__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.i9__gate_cover (\__mp_gen_immdec_w_eq_4.i9__gate );
  miter_def_prop #(5, "cover") \__mp_gen_immdec_w_eq_4.rd_addr__gate_cover (\__mp_gen_immdec_w_eq_4.rd_addr__gate );
  miter_def_prop #(5, "cover") \__mp_gen_immdec_w_eq_4.rs1_addr__gate_cover (\__mp_gen_immdec_w_eq_4.rs1_addr__gate );
  miter_def_prop #(5, "cover") \__mp_gen_immdec_w_eq_4.rs2_addr__gate_cover (\__mp_gen_immdec_w_eq_4.rs2_addr__gate );
  miter_def_prop #(1, "cover") \__mp_gen_immdec_w_eq_4.signbit__gate_cover (\__mp_gen_immdec_w_eq_4.signbit__gate );
`endif
`ifdef COVER_DEF_GOLD_OUTPUTS
  miter_def_prop #(4, "cover") \__po_o_csr_imm__gold_cover (\__po_o_csr_imm__gold );
  miter_def_prop #(4, "cover") \__po_o_imm__gold_cover (\__po_o_imm__gold );
  miter_def_prop #(5, "cover") \__po_o_rd_addr__gold_cover (\__po_o_rd_addr__gold );
  miter_def_prop #(5, "cover") \__po_o_rs1_addr__gold_cover (\__po_o_rs1_addr__gold );
  miter_def_prop #(5, "cover") \__po_o_rs2_addr__gold_cover (\__po_o_rs2_addr__gold );
`endif
`ifdef COVER_DEF_GATE_OUTPUTS
  miter_def_prop #(4, "cover") \__po_o_csr_imm__gate_cover (\__po_o_csr_imm__gate );
  miter_def_prop #(4, "cover") \__po_o_imm__gate_cover (\__po_o_imm__gate );
  miter_def_prop #(5, "cover") \__po_o_rd_addr__gate_cover (\__po_o_rd_addr__gate );
  miter_def_prop #(5, "cover") \__po_o_rs1_addr__gate_cover (\__po_o_rs1_addr__gate );
  miter_def_prop #(5, "cover") \__po_o_rs2_addr__gate_cover (\__po_o_rs2_addr__gate );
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
module \gold.serv_immdec (
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_cnt_done ,
  input  [  0:0] \__pi_i_cnt_en ,
  input  [  0:0] \__pi_i_csr_imm_en ,
  input  [  3:0] \__pi_i_ctrl ,
  input  [  3:0] \__pi_i_immdec_en ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [ 24:0] \__pi_i_wb_rdt ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i10 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i11 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i12 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i13 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i14 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i15 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i16 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i17 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i18 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i19 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i20 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i20_2 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i21 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i22 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i23 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i24 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i25 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i26 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i27 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i28 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i29 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i30 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i31 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i7 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i7_2 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i8 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i9 ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rd_addr ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rs1_addr ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rs2_addr ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.signbit ,
  output [  3:0] \__po_o_csr_imm ,
  output [  3:0] \__po_o_imm ,
  output [  4:0] \__po_o_rd_addr ,
  output [  4:0] \__po_o_rs1_addr ,
  output [  4:0] \__po_o_rs2_addr
);
endmodule
module \gate.serv_immdec (
  input  [  0:0] \__pi_i_clk ,
  input  [  0:0] \__pi_i_cnt_done ,
  input  [  0:0] \__pi_i_cnt_en ,
  input  [  0:0] \__pi_i_csr_imm_en ,
  input  [  3:0] \__pi_i_ctrl ,
  input  [  3:0] \__pi_i_immdec_en ,
  input  [  0:0] \__pi_i_wb_en ,
  input  [ 24:0] \__pi_i_wb_rdt ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i10 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i11 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i12 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i13 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i14 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i15 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i16 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i17 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i18 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i19 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i20 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i20_2 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i21 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i22 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i23 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i24 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i25 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i26 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i27 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i28 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i29 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i30 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i31 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i7 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i7_2 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i8 ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.i9 ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rd_addr ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rs1_addr ,
  output [  4:0] \__mp_gen_immdec_w_eq_4.rs2_addr ,
  output [  0:0] \__mp_gen_immdec_w_eq_4.signbit ,
  output [  3:0] \__po_o_csr_imm ,
  output [  3:0] \__po_o_imm ,
  output [  4:0] \__po_o_rd_addr ,
  output [  4:0] \__po_o_rs1_addr ,
  output [  4:0] \__po_o_rs2_addr
);
endmodule
