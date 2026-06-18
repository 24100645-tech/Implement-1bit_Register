//REG1_ARCH
module REG1_ARCH_MODEL (
  input D, C, nP, nR, L,
  output Q, Qbar
);
  wire output_Y;
  
  D_FF d_ff_inst (.D(output_Y), .C(C), .nP(nP), .nR(nR), .Q(Q), .Qbar(Qbar));
  MUX_2x1 mux_2x1_inst (.S(L), .I0(Q), .I1(D), .Y(output_Y));
  
endmodule

//D_FF
module D_FF (
  input D, C, nP, nR,
  output Q, Qbar
);
  wire Q_S;
  wire Qbar_R;
  
  SR_LATCH sr_latch_inst (.S(Q_S), .C(C), .R(Qbar_R), .nP(nP), .nR(nR), .Q(Q), .Qbar(Qbar));
  D_LATCH d_latch_inst (.D(D), .C(~ C), .nP(nP), .nR(nR), .Q(Q_S), .Qbar(Qbar_R));
  
endmodule

//SR_Latch
module SR_LATCH (
  input S, C, R, nP, nR,
  output Q, Qbar
);
  wire s_nand_c;
  wire r_nand_c;
  
  nand nand_gate_sr_latch_1 (s_nand_c, S, C);
  nand nand_gate_sr_latch_2 (r_nand_c, R, C);
  nand nand_gate_sr_latch_3 (Q, s_nand_c, nP, Qbar);
  nand nand_gate_sr_latch_4 (Qbar, Q, nR, r_nand_c);
  
endmodule

//D_Latch
module D_LATCH (
  input D, C, nP, nR,
  output Q, Qbar
);
  wire d_nand_not_c;
  wire not_d_nand_c;
  
  not not_gate (not_d, D);
  nand nand_gate_d_latch_1 (d_nand_not_c, D, C);
  nand nand_gate_d_latch_2 (not_d_nand_c, not_d, C);
  nand nand_gate_d_latch_3 (Q, nP, d_nand_not_c, Qbar);
  nand nand_gate_d_latch_4 (Qbar, nR, not_d_nand_c, Q);

endmodule

//Mux2x1
module MUX_2x1 (
  input S, I0, I1, 
  output Y
);
  wire not_S;
  wire not_S_and_I0;
  wire S_and_I1;
  
  not not_gate (not_S, S);
  and and_gate_I0 (not_S_and_I0, I0, not_S);
  and and_gate_I1 (S_and_I1, I1, S);
  or or_gate (Y, not_S_and_I0, S_and_I1);
  
endmodule
  