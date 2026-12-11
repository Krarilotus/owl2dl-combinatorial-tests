% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : (($true & p_s(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($false => (?[Y6 : obj] : (p_s(Y6, Y5) & (?[Y7 : obj] : (p_s(Y7, Y6) & p_r(Y7, i_b)))))))).
tff(ax_3, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => (((V9 = lit_int_0)) | dt_string(V9))))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z20 : obj, W21 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj] : ((p_r(Y12, X10) & (![Y14 : obj] : (p_s(Y14, Y12) => c_B(Y14))) & p_r(Y13, X10) & (![Y15 : obj] : (p_s(Y15, Y13) => c_B(Y15)))) => ((Y12 = Y13)))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, Y11) & (![Y18 : obj] : (p_s(Y18, Y16) => c_B(Y18))) & p_r(Y17, Y11) & (![Y19 : obj] : (p_s(Y19, Y17) => c_B(Y19)))) => ((Y16 = Y17)))) & named(Z20) & p_s(X10, Z20) & p_s(Y11, Z20) & dp_d(X10, W21) & dp_d(Y11, W21)) => (X10 = Y11)))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj, Z32 : obj, W33 : dat] : ((named(X22) & named(Y23) & (?[Y24 : obj, Y25 : obj] : (p_s(Y24, X22) & (![Y26 : obj] : (p_s(Y24, Y26) => p_r(Y26, Y26))) & p_s(Y25, X22) & (![Y27 : obj] : (p_s(Y25, Y27) => p_r(Y27, Y27))) & (Y24 != Y25))) & (?[Y28 : obj, Y29 : obj] : (p_s(Y28, Y23) & (![Y30 : obj] : (p_s(Y28, Y30) => p_r(Y30, Y30))) & p_s(Y29, Y23) & (![Y31 : obj] : (p_s(Y29, Y31) => p_r(Y31, Y31))) & (Y28 != Y29))) & named(Z32) & $true & $true & dp_d(X22, W33) & dp_d(Y23, W33)) => (X22 = Y23)))).
tff(ax_6, axiom, $false).
