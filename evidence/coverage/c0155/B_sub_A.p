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
tff(ax_1, axiom, (![X1 : obj] : (((?[Y2 : obj] : (p_s(Y2, X1) & p_s(i_b, Y2))) & (![Y3 : obj, Y4 : obj] : ((p_s(Y3, X1) & p_s(i_b, Y3) & p_s(Y4, X1) & p_s(i_b, Y4)) => ((Y3 = Y4))))) => $false))).
tff(ax_2, axiom, (![X5 : obj] : ~(p_s(X5, X5)))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : ~(dp_d(X6, V7) & $false))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z26 : obj, W27 : dat] : ((named(X8) & named(Y9) & (![Y10 : obj, Y11 : obj] : ((p_s(X8, Y10) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y10) & p_r(i_a, Y12) & p_s(Y13, Y10) & p_r(i_a, Y13) & p_s(Y14, Y10) & p_r(i_a, Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & p_s(X8, Y11) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, Y11) & p_r(i_a, Y15) & p_s(Y16, Y11) & p_r(i_a, Y16) & p_s(Y17, Y11) & p_r(i_a, Y17)) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) => ((Y10 = Y11)))) & (![Y18 : obj, Y19 : obj] : ((p_s(Y9, Y18) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, Y18) & p_r(i_a, Y20) & p_s(Y21, Y18) & p_r(i_a, Y21) & p_s(Y22, Y18) & p_r(i_a, Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & p_s(Y9, Y19) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y19) & p_r(i_a, Y23) & p_s(Y24, Y19) & p_r(i_a, Y24) & p_s(Y25, Y19) & p_r(i_a, Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) => ((Y18 = Y19)))) & named(Z26) & $true & $true & dp_d(X8, W27) & dp_d(Y9, W27)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X28 : obj, Y29 : obj, Z34 : obj] : ((named(X28) & named(Y29) & (?[Y30 : obj] : (p_r(X28, Y30) & ($true & (![V31 : dat] : ~(dp_d(Y30, V31) & dt_string(V31)))))) & (?[Y32 : obj] : (p_r(Y29, Y32) & ($true & (![V33 : dat] : ~(dp_d(Y32, V33) & dt_string(V33)))))) & named(Z34) & p_r(Z34, X28) & p_r(Z34, Y29)) => (X28 = Y29)))).
tff(ax_6, axiom, $true).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
