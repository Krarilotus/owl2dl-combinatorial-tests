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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_s(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, X4 : obj, Y5 : obj] : ((p_s(X3, Y5) & p_s(X4, Y5)) => (X3 = X4)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z18 : obj] : ((named(X6) & named(Y7) & (~(((?[Y8 : obj, Y9 : obj] : (p_s(Y8, X6) & p_r(Y8, Y8) & p_s(Y9, X6) & p_r(Y9, Y9) & (Y8 != Y9))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y10, X6) & p_r(Y10, Y10) & p_s(Y11, X6) & p_r(Y11, Y11) & p_s(Y12, X6) & p_r(Y12, Y12)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))))) & (~(((?[Y13 : obj, Y14 : obj] : (p_s(Y13, Y7) & p_r(Y13, Y13) & p_s(Y14, Y7) & p_r(Y14, Y14) & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, Y7) & p_r(Y15, Y15) & p_s(Y16, Y7) & p_r(Y16, Y16) & p_s(Y17, Y7) & p_r(Y17, Y17)) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))))) & named(Z18) & p_r(X6, Z18) & p_r(Y7, Z18)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X19 : obj, Y20 : obj, Z29 : obj, W30 : dat] : ((named(X19) & named(Y20) & (?[Y21 : obj, Y22 : obj] : (p_r(X19, Y21) & (![V23 : dat] : ($false => (dt_integer(V23) & dt_int_ge1(V23)))) & p_r(X19, Y22) & (![V24 : dat] : ($false => (dt_integer(V24) & dt_int_ge1(V24)))) & (Y21 != Y22))) & (?[Y25 : obj, Y26 : obj] : (p_r(Y20, Y25) & (![V27 : dat] : ($false => (dt_integer(V27) & dt_int_ge1(V27)))) & p_r(Y20, Y26) & (![V28 : dat] : ($false => (dt_integer(V28) & dt_int_ge1(V28)))) & (Y25 != Y26))) & named(Z29) & $true & $true & dp_d(X19, W30) & dp_d(Y20, W30)) => (X19 = Y20)))).
tff(ax_5, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
