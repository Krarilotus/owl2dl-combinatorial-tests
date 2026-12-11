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
tff(ax_1, axiom, (![X1 : obj] : ((![Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, Y2))) => p_r(i_a, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ~(p_r(X3, Y4) & p_s(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, X6 : obj, Y7 : obj] : ((p_r(Y7, X5) & p_r(Y7, X6)) => (X5 = X6)))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => ($true | dt_integer(V9))))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z20 : obj, W21 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj] : ($false => (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y13, Y12) & ((Y13 = i_b)) & p_r(Y14, Y12) & ((Y14 = i_b)) & p_r(Y15, Y12) & ((Y15 = i_b))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))) & (![Y16 : obj] : ($false => (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y16) & ((Y17 = i_b)) & p_r(Y18, Y16) & ((Y18 = i_b)) & p_r(Y19, Y16) & ((Y19 = i_b))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))) & named(Z20) & $true & $true & dp_d(X10, W21) & dp_d(Y11, W21)) => (X10 = Y11)))).
tff(ax_6, axiom, (![X22 : obj, Y23 : obj, Z36 : obj] : ((named(X22) & named(Y23) & ((?[Y24 : obj] : (p_r(X22, Y24) & (![Y25 : obj] : ($true => p_s(i_a, Y25))))) & (![Y26 : obj, Y27 : obj] : ((p_r(X22, Y26) & (![Y28 : obj] : ($true => p_s(i_a, Y28))) & p_r(X22, Y27) & (![Y29 : obj] : ($true => p_s(i_a, Y29)))) => ((Y26 = Y27))))) & ((?[Y30 : obj] : (p_r(Y23, Y30) & (![Y31 : obj] : ($true => p_s(i_a, Y31))))) & (![Y32 : obj, Y33 : obj] : ((p_r(Y23, Y32) & (![Y34 : obj] : ($true => p_s(i_a, Y34))) & p_r(Y23, Y33) & (![Y35 : obj] : ($true => p_s(i_a, Y35)))) => ((Y32 = Y33))))) & named(Z36) & p_s(X22, Z36) & p_s(Y23, Z36)) => (X22 = Y23)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
