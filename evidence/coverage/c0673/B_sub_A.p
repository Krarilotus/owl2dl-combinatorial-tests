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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((?[V2 : dat, V3 : dat] : ($false & dt_string(V2) & $false & dt_string(V3) & (V2 != V3))) | p_r(i_a, X1))))).
tff(ax_2, axiom, (![X4 : obj] : ~((?[V5 : dat, V6 : dat] : ($false & dt_string(V5) & $false & dt_string(V6) & (V5 != V6))) & p_r(i_a, X4)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => (?[Y9 : obj, Y10 : obj] : (p_s(X7, Y9) & ((?[Y11 : obj, Y12 : obj] : (p_r(Y11, Y9) & p_r(i_a, Y11) & p_r(Y12, Y9) & p_r(i_a, Y12) & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y13, Y9) & p_r(i_a, Y13) & p_r(Y14, Y9) & p_r(i_a, Y14) & p_r(Y15, Y9) & p_r(i_a, Y15)) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & p_s(X7, Y10) & ((?[Y16 : obj, Y17 : obj] : (p_r(Y16, Y10) & p_r(i_a, Y16) & p_r(Y17, Y10) & p_r(i_a, Y17) & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y10) & p_r(i_a, Y18) & p_r(Y19, Y10) & p_r(i_a, Y19) & p_r(Y20, Y10) & p_r(i_a, Y20)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & (Y9 != Y10)))))).
tff(ax_4, axiom, (![X21 : obj, X22 : obj, Y23 : obj] : ((p_s(Y23, X21) & p_s(Y23, X22)) => (X21 = X22)))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj, Z32 : obj] : ((named(X24) & named(Y25) & ($true & (![Y26 : obj] : ~(p_s(Y26, X24) & (?[Y27 : obj, Y28 : obj] : (p_r(Y26, Y27) & ((Y27 = i_b)) & p_r(Y26, Y28) & ((Y28 = i_b)) & (Y27 != Y28)))))) & ($true & (![Y29 : obj] : ~(p_s(Y29, Y25) & (?[Y30 : obj, Y31 : obj] : (p_r(Y29, Y30) & ((Y30 = i_b)) & p_r(Y29, Y31) & ((Y31 = i_b)) & (Y30 != Y31)))))) & named(Z32) & p_s(X24, Z32) & p_s(Y25, Z32)) => (X24 = Y25)))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
