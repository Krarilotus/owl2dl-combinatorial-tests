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
tff(ax_1, axiom, (![X1 : obj] : ($false <=> (![Y2 : obj] : (p_s(X1, Y2) => p_s(Y2, Y2)))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => (?[Y5 : obj] : ($false & $true))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : ($true => (p_s(Y7, Y7) | p_s(Y7, Y7))))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj] : (p_r(Y9, X8) => (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(Y9, Y10) & ((?[Y13 : obj, Y14 : obj] : (p_s(Y13, Y10) & $true & p_s(Y14, Y10) & $true & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, Y10) & $true & p_s(Y16, Y10) & $true & p_s(Y17, Y10) & $true) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & p_r(Y9, Y11) & ((?[Y18 : obj, Y19 : obj] : (p_s(Y18, Y11) & $true & p_s(Y19, Y11) & $true & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, Y11) & $true & p_s(Y21, Y11) & $true & p_s(Y22, Y11) & $true) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & p_r(Y9, Y12) & ((?[Y23 : obj, Y24 : obj] : (p_s(Y23, Y12) & $true & p_s(Y24, Y12) & $true & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y25, Y12) & $true & p_s(Y26, Y12) & $true & p_s(Y27, Y12) & $true) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))))).
tff(ax_5, axiom, (![X28 : obj, Y29 : obj] : (p_r(X28, Y29) => ~(p_r(Y29, X28))))).
tff(ax_6, axiom, (![X30 : obj, V31 : dat] : ($false => (p_r(X30, X30) & $true)))).
