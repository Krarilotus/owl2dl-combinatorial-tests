% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (~($true))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => (p_r(i_b, Y6) & $true)))).
tff(ax_4, axiom, (![X7 : obj] : $false)).
tff(ax_5, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => ((?[Y10 : obj] : (p_r(X8, Y10) & (?[Y11 : obj, Y12 : obj] : (p_s(Y11, Y10) & ((Y11 = i_b)) & p_s(Y12, Y10) & ((Y12 = i_b)) & (Y11 != Y12))))) & (![Y13 : obj, Y14 : obj] : ((p_r(X8, Y13) & (?[Y15 : obj, Y16 : obj] : (p_s(Y15, Y13) & ((Y15 = i_b)) & p_s(Y16, Y13) & ((Y16 = i_b)) & (Y15 != Y16))) & p_r(X8, Y14) & (?[Y17 : obj, Y18 : obj] : (p_s(Y17, Y14) & ((Y17 = i_b)) & p_s(Y18, Y14) & ((Y18 = i_b)) & (Y17 != Y18)))) => ((Y13 = Y14)))))))).
tff(ax_6, axiom, (![X19 : obj, V20 : dat] : ($false => (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(X19, Y21) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, Y21) & p_r(Y24, i_b) & p_s(Y25, Y21) & p_r(Y25, i_b) & p_s(Y26, Y21) & p_r(Y26, i_b)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & p_s(X19, Y22) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, Y22) & p_r(Y27, i_b) & p_s(Y28, Y22) & p_r(Y28, i_b) & p_s(Y29, Y22) & p_r(Y29, i_b)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & p_s(X19, Y23) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, Y23) & p_r(Y30, i_b) & p_s(Y31, Y23) & p_r(Y31, i_b) & p_s(Y32, Y23) & p_r(Y32, i_b)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))))).
