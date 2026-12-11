% Question: A_sub_B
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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (p_s(X1, X1) | (?[Y2 : obj] : ($true & $true)))))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_s(X3, X3) & (?[Y4 : obj] : ($true & $true))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) <=> p_s(X5, Y6)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : ($false <=> $false))).
tff(ax_5, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => (?[Y11 : obj] : (p_r(Y11, Y10) & (![Y12 : obj] : ~(p_r(Y12, Y11) & $false))))))).
tff(ax_6, axiom, (![X13 : obj, Y14 : obj, Z27 : obj, W28 : dat] : ((named(X13) & named(Y14) & (?[Y15 : obj, Y16 : obj] : (p_r(X13, Y15) & (![Y17 : obj, Y18 : obj] : ((p_s(Y17, Y15) & p_s(Y17, i_a) & p_s(Y18, Y15) & p_s(Y18, i_a)) => ((Y17 = Y18)))) & p_r(X13, Y16) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y16) & p_s(Y19, i_a) & p_s(Y20, Y16) & p_s(Y20, i_a)) => ((Y19 = Y20)))) & (Y15 != Y16))) & (?[Y21 : obj, Y22 : obj] : (p_r(Y14, Y21) & (![Y23 : obj, Y24 : obj] : ((p_s(Y23, Y21) & p_s(Y23, i_a) & p_s(Y24, Y21) & p_s(Y24, i_a)) => ((Y23 = Y24)))) & p_r(Y14, Y22) & (![Y25 : obj, Y26 : obj] : ((p_s(Y25, Y22) & p_s(Y25, i_a) & p_s(Y26, Y22) & p_s(Y26, i_a)) => ((Y25 = Y26)))) & (Y21 != Y22))) & named(Z27) & $true & $true & dp_d(X13, W28) & dp_d(Y14, W28)) => (X13 = Y14)))).
tff(ax_7, axiom, (![Y29 : obj, Y30 : obj] : ((p_r(i_a, Y29) & (?[V31 : dat] : (dp_d(Y29, V31) & (dt_integer(V31) & dt_int_ge1(V31)))) & p_r(i_a, Y30) & (?[V32 : dat] : (dp_d(Y30, V32) & (dt_integer(V32) & dt_int_ge1(V32))))) => ((Y29 = Y30))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
