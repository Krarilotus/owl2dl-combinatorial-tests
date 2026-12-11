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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => ($false & p_r(X1, i_b))))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : ~(dp_d(X3, V4) & $false))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z23 : obj] : ((named(X5) & named(Y6) & (![Y7 : obj, Y8 : obj] : ((p_r(X5, Y7) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y9, Y7) & $true & p_r(Y10, Y7) & $true & p_r(Y11, Y7) & $true) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_r(X5, Y8) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y8) & $true & p_r(Y13, Y8) & $true & p_r(Y14, Y8) & $true) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) => ((Y7 = Y8)))) & (![Y15 : obj, Y16 : obj] : ((p_r(Y6, Y15) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y15) & $true & p_r(Y18, Y15) & $true & p_r(Y19, Y15) & $true) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & p_r(Y6, Y16) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, Y16) & $true & p_r(Y21, Y16) & $true & p_r(Y22, Y16) & $true) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) => ((Y15 = Y16)))) & named(Z23) & p_r(X5, Z23) & p_r(Y6, Z23)) => (X5 = Y6)))).
tff(ax_4, axiom, (![X24 : obj, Y25 : obj, Z30 : obj, W31 : dat] : ((named(X24) & named(Y25) & (![Y26 : obj] : ~(p_r(X24, Y26) & (?[V27 : dat] : (dp_d(Y26, V27) & (dt_integer(V27) & dt_int_le0(V27)))))) & (![Y28 : obj] : ~(p_r(Y25, Y28) & (?[V29 : dat] : (dp_d(Y28, V29) & (dt_integer(V29) & dt_int_le0(V29)))))) & named(Z30) & $true & $true & dp_d(X24, W31) & dp_d(Y25, W31)) => (X24 = Y25)))).
tff(ax_5, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
