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
tff(ax_1, axiom, (![X1 : obj] : ~((?[Y2 : obj] : (p_r(X1, Y2) & dp_d(Y2, lit_int_1))) & $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => (?[Y5 : obj] : ($true & (![Y6 : obj] : (p_r(Y6, Y5) => p_r(Y6, Y6)))))))).
tff(ax_3, axiom, (![X7 : obj] : p_s(X7, X7))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z20 : obj, W21 : dat] : ((named(X8) & named(Y9) & ((?[Y10 : obj, Y11 : obj] : (p_r(X8, Y10) & (~(((Y10 = i_a)))) & p_r(X8, Y11) & (~(((Y11 = i_a)))) & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(X8, Y12) & (~(((Y12 = i_a)))) & p_r(X8, Y13) & (~(((Y13 = i_a)))) & p_r(X8, Y14) & (~(((Y14 = i_a))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & ((?[Y15 : obj, Y16 : obj] : (p_r(Y9, Y15) & (~(((Y15 = i_a)))) & p_r(Y9, Y16) & (~(((Y16 = i_a)))) & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y9, Y17) & (~(((Y17 = i_a)))) & p_r(Y9, Y18) & (~(((Y18 = i_a)))) & p_r(Y9, Y19) & (~(((Y19 = i_a))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & named(Z20) & $true & $true & dp_d(X8, W21) & dp_d(Y9, W21)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj, Z26 : obj, W27 : dat] : ((named(X22) & named(Y23) & ($true & (![Y24 : obj] : ~(p_r(Y24, X22) & $true))) & ($true & (![Y25 : obj] : ~(p_r(Y25, Y23) & $true))) & named(Z26) & p_r(X22, Z26) & p_r(Y23, Z26) & dp_d(X22, W27) & dp_d(Y23, W27)) => (X22 = Y23)))).
tff(ax_6, axiom, ~(p_r(i_a, i_b))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
