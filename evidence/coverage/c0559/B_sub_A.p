% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
tff(t_dp_d, type, dp_d : (obj * dat) > $o).
tff(t_i_a, type, i_a : obj).
tff(t_i_b, type, i_b : obj).
tff(t_dt_integer, type, dt_integer : dat > $o).
tff(t_dt_string, type, dt_string : dat > $o).
tff(t_dt_int_le0, type, dt_int_le0 : dat > $o).
tff(t_dt_int_ge1, type, dt_int_ge1 : dat > $o).
tff(t_lit_int_0, type, lit_int_0 : dat).
tff(t_d_neg_1, type, d_neg_1 : dat).
tff(t_d_neg_2, type, d_neg_2 : dat).
tff(t_d_neg_3, type, d_neg_3 : dat).
tff(t_lit_int_1, type, lit_int_1 : dat).
tff(t_d_pos_2, type, d_pos_2 : dat).
tff(t_d_pos_3, type, d_pos_3 : dat).
tff(t_d_pos_4, type, d_pos_4 : dat).
tff(t_d_str_1, type, d_str_1 : dat).
tff(t_d_str_2, type, d_str_2 : dat).
tff(t_d_str_3, type, d_str_3 : dat).
tff(t_d_oth_1, type, d_oth_1 : dat).
tff(t_d_oth_2, type, d_oth_2 : dat).
tff(t_d_oth_3, type, d_oth_3 : dat).
tff(dt_int_part, axiom, ![V : dat] : (dt_integer(V) <=> (dt_int_le0(V) | dt_int_ge1(V)))).
tff(dt_int_disj, axiom, ![V : dat] : ~(dt_int_le0(V) & dt_int_ge1(V))).
tff(dt_int_str_disj, axiom, ![V : dat] : ~(dt_integer(V) & dt_string(V))).
tff(dt_mem_lit_int_0, axiom, dt_int_le0(lit_int_0)).
tff(dt_mem_d_neg_1, axiom, dt_int_le0(d_neg_1)).
tff(dt_mem_d_neg_2, axiom, dt_int_le0(d_neg_2)).
tff(dt_mem_d_neg_3, axiom, dt_int_le0(d_neg_3)).
tff(dt_mem_lit_int_1, axiom, dt_int_ge1(lit_int_1)).
tff(dt_mem_d_pos_2, axiom, dt_int_ge1(d_pos_2)).
tff(dt_mem_d_pos_3, axiom, dt_int_ge1(d_pos_3)).
tff(dt_mem_d_pos_4, axiom, dt_int_ge1(d_pos_4)).
tff(dt_mem_d_str_1, axiom, dt_string(d_str_1)).
tff(dt_mem_d_str_2, axiom, dt_string(d_str_2)).
tff(dt_mem_d_str_3, axiom, dt_string(d_str_3)).
tff(dt_mem_d_oth_1, axiom, (~dt_integer(d_oth_1) & ~dt_string(d_oth_1))).
tff(dt_mem_d_oth_2, axiom, (~dt_integer(d_oth_2) & ~dt_string(d_oth_2))).
tff(dt_mem_d_oth_3, axiom, (~dt_integer(d_oth_3) & ~dt_string(d_oth_3))).
tff(dt_neq_neg_0_1, axiom, (lit_int_0 != d_neg_1)).
tff(dt_neq_neg_0_2, axiom, (lit_int_0 != d_neg_2)).
tff(dt_neq_neg_0_3, axiom, (lit_int_0 != d_neg_3)).
tff(dt_neq_neg_1_2, axiom, (d_neg_1 != d_neg_2)).
tff(dt_neq_neg_1_3, axiom, (d_neg_1 != d_neg_3)).
tff(dt_neq_neg_2_3, axiom, (d_neg_2 != d_neg_3)).
tff(dt_neq_pos_0_1, axiom, (lit_int_1 != d_pos_2)).
tff(dt_neq_pos_0_2, axiom, (lit_int_1 != d_pos_3)).
tff(dt_neq_pos_0_3, axiom, (lit_int_1 != d_pos_4)).
tff(dt_neq_pos_1_2, axiom, (d_pos_2 != d_pos_3)).
tff(dt_neq_pos_1_3, axiom, (d_pos_2 != d_pos_4)).
tff(dt_neq_pos_2_3, axiom, (d_pos_3 != d_pos_4)).
tff(dt_neq_str_0_1, axiom, (d_str_1 != d_str_2)).
tff(dt_neq_str_0_2, axiom, (d_str_1 != d_str_3)).
tff(dt_neq_str_1_2, axiom, (d_str_2 != d_str_3)).
tff(dt_neq_oth_0_1, axiom, (d_oth_1 != d_oth_2)).
tff(dt_neq_oth_0_2, axiom, (d_oth_1 != d_oth_3)).
tff(dt_neq_oth_1_2, axiom, (d_oth_2 != d_oth_3)).
tff(named_def, axiom, ![X : obj] : (named(X) <=> ((X = i_a) | (X = i_b)))).
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_r(Y3, X1) & ((?[Y6 : obj] : (p_s(Y6, Y3) & c_B(Y6))) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, Y3) & c_B(Y7) & p_s(Y8, Y3) & c_B(Y8)) => ((Y7 = Y8))))) & p_r(Y4, X1) & ((?[Y9 : obj] : (p_s(Y9, Y4) & c_B(Y9))) & (![Y10 : obj, Y11 : obj] : ((p_s(Y10, Y4) & c_B(Y10) & p_s(Y11, Y4) & c_B(Y11)) => ((Y10 = Y11))))) & p_r(Y5, X1) & ((?[Y12 : obj] : (p_s(Y12, Y5) & c_B(Y12))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y13, Y5) & c_B(Y13) & p_s(Y14, Y5) & c_B(Y14)) => ((Y13 = Y14)))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X15 : obj, Y16 : obj] : ($false => (?[Y17 : obj] : (p_r(Y17, X15) & (?[Y18 : obj] : (p_s(Y17, Y18) & dp_d(Y18, lit_int_1)))))))).
tff(ax_3, axiom, (![X19 : obj, X20 : obj, Y21 : obj] : ((p_s(Y21, X19) & p_s(Y21, X20)) => (X19 = X20)))).
tff(ax_4, axiom, (![X22 : obj, Y23 : obj] : (p_r(Y23, X22) => ~(p_r(X22, Y23))))).
tff(ax_5, axiom, (![X24 : obj, V25 : dat] : ($false => (dt_integer(V25) & dt_string(V25))))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z36 : obj] : ((named(X26) & named(Y27) & (?[Y28 : obj, Y29 : obj] : (p_s(X26, Y28) & (![Y30 : obj] : (p_s(Y30, Y28) => p_r(i_b, Y30))) & p_s(X26, Y29) & (![Y31 : obj] : (p_s(Y31, Y29) => p_r(i_b, Y31))) & (Y28 != Y29))) & (?[Y32 : obj, Y33 : obj] : (p_s(Y27, Y32) & (![Y34 : obj] : (p_s(Y34, Y32) => p_r(i_b, Y34))) & p_s(Y27, Y33) & (![Y35 : obj] : (p_s(Y35, Y33) => p_r(i_b, Y35))) & (Y32 != Y33))) & named(Z36) & p_r(X26, Z36) & p_r(Y27, Z36)) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
