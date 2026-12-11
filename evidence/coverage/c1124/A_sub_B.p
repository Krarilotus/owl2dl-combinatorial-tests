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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ((![Y2 : obj] : (p_s(Y2, X1) => p_s(i_b, Y2))) | p_s(X1, i_a))))).
tff(ax_2, axiom, (![X3 : obj] : ~((![Y4 : obj] : (p_s(Y4, X3) => p_s(i_b, Y4))) & p_s(X3, i_a)))).
tff(ax_3, axiom, (![X5 : obj] : ~(p_s(X5, X5)))).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj, Z8 : obj] : (($true & $true) => $true))).
tff(ax_5, axiom, (![X9 : obj, V10 : dat] : (dp_d(X9, V10) => (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(X9, Y11) & ((?[Y14 : obj, Y15 : obj] : (p_r(Y14, Y11) & p_s(Y14, i_b) & p_r(Y15, Y11) & p_s(Y15, i_b) & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y16, Y11) & p_s(Y16, i_b) & p_r(Y17, Y11) & p_s(Y17, i_b) & p_r(Y18, Y11) & p_s(Y18, i_b)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) & p_s(X9, Y12) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y19, Y12) & p_s(Y19, i_b) & p_r(Y20, Y12) & p_s(Y20, i_b) & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, Y12) & p_s(Y21, i_b) & p_r(Y22, Y12) & p_s(Y22, i_b) & p_r(Y23, Y12) & p_s(Y23, i_b)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & p_s(X9, Y13) & ((?[Y24 : obj, Y25 : obj] : (p_r(Y24, Y13) & p_s(Y24, i_b) & p_r(Y25, Y13) & p_s(Y25, i_b) & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y13) & p_s(Y26, i_b) & p_r(Y27, Y13) & p_s(Y27, i_b) & p_r(Y28, Y13) & p_s(Y28, i_b)) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))).
tff(ax_6, axiom, (![X29 : obj, V30 : dat] : ($false => ((dt_integer(V30) & dt_int_ge1(V30)) & dt_integer(V30))))).
tff(ax_7, axiom, (![X31 : obj, Y32 : obj, Z41 : obj] : ((named(X31) & named(Y32) & (?[Y33 : obj, Y34 : obj] : (p_r(Y33, X31) & (![Y35 : obj] : ($true => p_r(i_a, Y35))) & p_r(Y34, X31) & (![Y36 : obj] : ($true => p_r(i_a, Y36))) & (Y33 != Y34))) & (?[Y37 : obj, Y38 : obj] : (p_r(Y37, Y32) & (![Y39 : obj] : ($true => p_r(i_a, Y39))) & p_r(Y38, Y32) & (![Y40 : obj] : ($true => p_r(i_a, Y40))) & (Y37 != Y38))) & named(Z41) & $true & $true) => (X31 = Y32)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
