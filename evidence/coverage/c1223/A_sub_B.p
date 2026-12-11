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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (p_s(X1, X1) | $true)))).
tff(ax_2, axiom, (![X2 : obj] : ~(p_s(X2, X2) & $true))).
tff(ax_3, axiom, (![X3 : obj, Y4 : obj] : ~(p_r(X3, Y4) & p_r(Y4, X3)))).
tff(ax_4, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) => $true))).
tff(ax_5, axiom, (![X7 : obj, V8 : dat] : ($false => (?[Y9 : obj, Y10 : obj] : (p_r(Y9, X7) & ((?[Y11 : obj, Y12 : obj] : (p_s(Y11, Y9) & ((Y11 = i_a)) & p_s(Y12, Y9) & ((Y12 = i_a)) & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, Y9) & ((Y13 = i_a)) & p_s(Y14, Y9) & ((Y14 = i_a)) & p_s(Y15, Y9) & ((Y15 = i_a))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & p_r(Y10, X7) & ((?[Y16 : obj, Y17 : obj] : (p_s(Y16, Y10) & ((Y16 = i_a)) & p_s(Y17, Y10) & ((Y17 = i_a)) & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y18, Y10) & ((Y18 = i_a)) & p_s(Y19, Y10) & ((Y19 = i_a)) & p_s(Y20, Y10) & ((Y20 = i_a))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & (Y9 != Y10)))))).
tff(ax_6, axiom, (![X21 : obj, Y22 : obj, Z31 : obj, W32 : dat] : ((named(X21) & named(Y22) & (?[Y23 : obj, Y24 : obj] : (p_r(Y23, X21) & (?[Y25 : obj] : ($false & $false)) & p_r(Y24, X21) & (?[Y26 : obj] : ($false & $false)) & (Y23 != Y24))) & (?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y22) & (?[Y29 : obj] : ($false & $false)) & p_r(Y28, Y22) & (?[Y30 : obj] : ($false & $false)) & (Y27 != Y28))) & named(Z31) & $true & $true & dp_d(X21, W32) & dp_d(Y22, W32)) => (X21 = Y22)))).
tff(ax_7, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
