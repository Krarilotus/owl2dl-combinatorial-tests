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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (((?[Y2 : obj, Y3 : obj] : (p_r(X1, Y2) & p_s(Y2, Y2) & p_r(X1, Y3) & p_s(Y3, Y3) & (Y2 != Y3))) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_r(X1, Y4) & p_s(Y4, Y4) & p_r(X1, Y5) & p_s(Y5, Y5) & p_r(X1, Y6) & p_s(Y6, Y6)) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) | $true)))).
tff(ax_2, axiom, (![X7 : obj] : ~(((?[Y8 : obj, Y9 : obj] : (p_r(X7, Y8) & p_s(Y8, Y8) & p_r(X7, Y9) & p_s(Y9, Y9) & (Y8 != Y9))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(X7, Y10) & p_s(Y10, Y10) & p_r(X7, Y11) & p_s(Y11, Y11) & p_r(X7, Y12) & p_s(Y12, Y12)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & $true))).
tff(ax_3, axiom, (![X13 : obj, X14 : obj, Y15 : obj] : ((p_s(X13, Y15) & p_s(X14, Y15)) => (X13 = X14)))).
tff(ax_4, axiom, (![X16 : obj, V17 : dat] : ($false => $true))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, Z20 : obj] : ((named(X18) & named(Y19) & $true & $true & named(Z20) & p_s(Z20, X18) & p_s(Z20, Y19)) => (X18 = Y19)))).
tff(ax_6, axiom, (![X21 : obj, Y22 : obj, Z31 : obj] : ((named(X21) & named(Y22) & (?[Y23 : obj, Y24 : obj] : (p_r(Y23, X21) & (?[V25 : dat] : (dp_d(Y23, V25) & ((V25 = lit_int_1)))) & p_r(Y24, X21) & (?[V26 : dat] : (dp_d(Y24, V26) & ((V26 = lit_int_1)))) & (Y23 != Y24))) & (?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y22) & (?[V29 : dat] : (dp_d(Y27, V29) & ((V29 = lit_int_1)))) & p_r(Y28, Y22) & (?[V30 : dat] : (dp_d(Y28, V30) & ((V30 = lit_int_1)))) & (Y27 != Y28))) & named(Z31) & p_r(Z31, X21) & p_r(Z31, Y22)) => (X21 = Y22)))).
tff(ax_7, axiom, ~(dp_d(i_b, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
