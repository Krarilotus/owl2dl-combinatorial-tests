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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) <=> $false))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : (dp_d(X3, V4) <=> $false))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) => (((V6 = lit_int_0)) | $true)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z29 : obj] : ((named(X7) & named(Y8) & ((?[Y9 : obj, Y10 : obj] : (p_r(Y9, X7) & (![Y11 : obj] : (p_s(Y11, Y9) => dp_d(Y11, lit_int_1))) & p_r(Y10, X7) & (![Y12 : obj] : (p_s(Y12, Y10) => dp_d(Y12, lit_int_1))) & (Y9 != Y10))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y13, X7) & (![Y16 : obj] : (p_s(Y16, Y13) => dp_d(Y16, lit_int_1))) & p_r(Y14, X7) & (![Y17 : obj] : (p_s(Y17, Y14) => dp_d(Y17, lit_int_1))) & p_r(Y15, X7) & (![Y18 : obj] : (p_s(Y18, Y15) => dp_d(Y18, lit_int_1)))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y19, Y8) & (![Y21 : obj] : (p_s(Y21, Y19) => dp_d(Y21, lit_int_1))) & p_r(Y20, Y8) & (![Y22 : obj] : (p_s(Y22, Y20) => dp_d(Y22, lit_int_1))) & (Y19 != Y20))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, Y8) & (![Y26 : obj] : (p_s(Y26, Y23) => dp_d(Y26, lit_int_1))) & p_r(Y24, Y8) & (![Y27 : obj] : (p_s(Y27, Y24) => dp_d(Y27, lit_int_1))) & p_r(Y25, Y8) & (![Y28 : obj] : (p_s(Y28, Y25) => dp_d(Y28, lit_int_1)))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & named(Z29) & $true & $true) => (X7 = Y8)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
