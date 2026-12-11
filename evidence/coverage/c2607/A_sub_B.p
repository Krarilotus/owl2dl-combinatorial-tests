% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X1, X2) & p_r(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) => (?[Y6 : obj] : ($false & (![Y7 : obj] : ~(p_r(Y6, Y7) & ((Y7 = i_a) | (Y7 = i_b))))))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj] : (p_r(Y9, X8) => ((?[Y10 : obj] : (p_r(Y9, Y10) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y10, Y11) & dp_d(Y11, lit_int_1) & p_s(Y10, Y12) & dp_d(Y12, lit_int_1) & p_s(Y10, Y13) & dp_d(Y13, lit_int_1)) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))) & (![Y14 : obj, Y15 : obj] : ((p_r(Y9, Y14) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y14, Y16) & dp_d(Y16, lit_int_1) & p_s(Y14, Y17) & dp_d(Y17, lit_int_1) & p_s(Y14, Y18) & dp_d(Y18, lit_int_1)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & p_r(Y9, Y15) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y15, Y19) & dp_d(Y19, lit_int_1) & p_s(Y15, Y20) & dp_d(Y20, lit_int_1) & p_s(Y15, Y21) & dp_d(Y21, lit_int_1)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) => ((Y14 = Y15)))))))).
tff(ax_4, axiom, (![X22 : obj, Y23 : obj] : (p_s(Y23, X22) => (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y23, Y24) & (![Y27 : obj] : (p_s(Y24, Y27) => p_r(Y27, i_b))) & p_s(Y23, Y25) & (![Y28 : obj] : (p_s(Y25, Y28) => p_r(Y28, i_b))) & p_s(Y23, Y26) & (![Y29 : obj] : (p_s(Y26, Y29) => p_r(Y29, i_b)))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))))).
tff(ax_5, axiom, (![X30 : obj, X31 : obj, Y32 : obj] : ((p_r(X30, Y32) & p_r(X31, Y32)) => (X30 = X31)))).
tff(ax_6, axiom, (![X33 : obj, V34 : dat] : ~(dp_d(X33, V34) & $false))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
