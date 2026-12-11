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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((?[V2 : dat] : (dp_d(X1, V2) & (dt_integer(V2) & dt_int_le0(V2)))) | $false)))).
tff(ax_2, axiom, (![X3 : obj] : ~((?[V4 : dat] : (dp_d(X3, V4) & (dt_integer(V4) & dt_int_le0(V4)))) & $false))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => (?[Y7 : obj, Y8 : obj] : (p_r(X5, Y7) & (![Y9 : obj] : ~(p_r(Y9, Y7) & p_r(Y9, Y9))) & p_r(X5, Y8) & (![Y10 : obj] : ~(p_r(Y10, Y8) & p_r(Y10, Y10))) & (Y7 != Y8)))))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj] : (p_s(Y12, X11) => ($true & (![Y13 : obj] : ~(p_s(Y13, Y12) & (~(p_r(Y13, Y13))))))))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj] : (p_s(X14, Y15) => ~(p_s(Y15, X14))))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z30 : obj] : ((named(X16) & named(Y17) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, X16) & (![V21 : dat] : ($false => ((V21 = lit_int_0) | (V21 = lit_int_1)))) & p_r(Y19, X16) & (![V22 : dat] : ($false => ((V22 = lit_int_0) | (V22 = lit_int_1)))) & p_r(Y20, X16) & (![V23 : dat] : ($false => ((V23 = lit_int_0) | (V23 = lit_int_1))))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y17) & (![V27 : dat] : ($false => ((V27 = lit_int_0) | (V27 = lit_int_1)))) & p_r(Y25, Y17) & (![V28 : dat] : ($false => ((V28 = lit_int_0) | (V28 = lit_int_1)))) & p_r(Y26, Y17) & (![V29 : dat] : ($false => ((V29 = lit_int_0) | (V29 = lit_int_1))))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & named(Z30) & p_r(Z30, X16) & p_r(Z30, Y17)) => (X16 = Y17)))).
tff(ax_7, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
