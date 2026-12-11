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
tff(ax_1, axiom, (![X1 : obj] : ~((?[V2 : dat] : (dp_d(X1, V2) & dt_string(V2))) & p_r(X1, i_b)))).
tff(ax_2, axiom, (![X3 : obj] : p_r(X3, X3))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) => ~(p_s(Y5, X4))))).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj, Z16 : obj] : ((named(X6) & named(Y7) & (?[Y8 : obj] : (p_s(X6, Y8) & ((?[Y9 : obj] : (p_s(Y8, Y9) & $false)) & (![Y10 : obj, Y11 : obj] : ((p_s(Y8, Y10) & $false & p_s(Y8, Y11) & $false) => ((Y10 = Y11))))))) & (?[Y12 : obj] : (p_s(Y7, Y12) & ((?[Y13 : obj] : (p_s(Y12, Y13) & $false)) & (![Y14 : obj, Y15 : obj] : ((p_s(Y12, Y14) & $false & p_s(Y12, Y15) & $false) => ((Y14 = Y15))))))) & named(Z16) & p_r(Z16, X6) & p_r(Z16, Y7)) => (X6 = Y7)))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj, Z31 : obj, W32 : dat] : ((named(X17) & named(Y18) & (?[Y19 : obj, Y20 : obj] : (p_s(Y19, X17) & (?[V21 : dat, V22 : dat] : (dp_d(Y19, V21) & dt_string(V21) & dp_d(Y19, V22) & dt_string(V22) & (V21 != V22))) & p_s(Y20, X17) & (?[V23 : dat, V24 : dat] : (dp_d(Y20, V23) & dt_string(V23) & dp_d(Y20, V24) & dt_string(V24) & (V23 != V24))) & (Y19 != Y20))) & (?[Y25 : obj, Y26 : obj] : (p_s(Y25, Y18) & (?[V27 : dat, V28 : dat] : (dp_d(Y25, V27) & dt_string(V27) & dp_d(Y25, V28) & dt_string(V28) & (V27 != V28))) & p_s(Y26, Y18) & (?[V29 : dat, V30 : dat] : (dp_d(Y26, V29) & dt_string(V29) & dp_d(Y26, V30) & dt_string(V30) & (V29 != V30))) & (Y25 != Y26))) & named(Z31) & p_s(Z31, X17) & p_s(Z31, Y18) & dp_d(X17, W32) & dp_d(Y18, W32)) => (X17 = Y18)))).
tff(ax_6, axiom, dp_d(i_b, lit_int_0)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
