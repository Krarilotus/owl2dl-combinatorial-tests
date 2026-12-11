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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (c_A(X1) | (?[Y2 : obj] : ($true & p_s(i_a, Y2))))))).
tff(ax_2, axiom, (![X3 : obj] : ~(c_A(X3) & (?[Y4 : obj] : ($true & p_s(i_a, Y4)))))).
tff(ax_3, axiom, (![X5 : obj] : $false)).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj] : (p_r(X6, Y7) => ~(p_r(Y7, X6))))).
tff(ax_5, axiom, (![X8 : obj, Y9 : obj, Z10 : obj] : ((p_s(X8, Y9) & p_s(Y9, Z10)) => p_s(X8, Z10)))).
tff(ax_6, axiom, (![X11 : obj, Y12 : obj, Z37 : obj] : ((named(X11) & named(Y12) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, X11) & ((?[V15 : dat, V16 : dat] : (dp_d(Y13, V15) & ((V15 = lit_int_1)) & dp_d(Y13, V16) & ((V16 = lit_int_1)) & (V15 != V16))) & (![V17 : dat, V18 : dat, V19 : dat] : ((dp_d(Y13, V17) & ((V17 = lit_int_1)) & dp_d(Y13, V18) & ((V18 = lit_int_1)) & dp_d(Y13, V19) & ((V19 = lit_int_1))) => ((V17 = V18) | (V17 = V19) | (V18 = V19))))) & p_r(Y14, X11) & ((?[V20 : dat, V21 : dat] : (dp_d(Y14, V20) & ((V20 = lit_int_1)) & dp_d(Y14, V21) & ((V21 = lit_int_1)) & (V20 != V21))) & (![V22 : dat, V23 : dat, V24 : dat] : ((dp_d(Y14, V22) & ((V22 = lit_int_1)) & dp_d(Y14, V23) & ((V23 = lit_int_1)) & dp_d(Y14, V24) & ((V24 = lit_int_1))) => ((V22 = V23) | (V22 = V24) | (V23 = V24)))))) => ((Y13 = Y14)))) & (![Y25 : obj, Y26 : obj] : ((p_r(Y25, Y12) & ((?[V27 : dat, V28 : dat] : (dp_d(Y25, V27) & ((V27 = lit_int_1)) & dp_d(Y25, V28) & ((V28 = lit_int_1)) & (V27 != V28))) & (![V29 : dat, V30 : dat, V31 : dat] : ((dp_d(Y25, V29) & ((V29 = lit_int_1)) & dp_d(Y25, V30) & ((V30 = lit_int_1)) & dp_d(Y25, V31) & ((V31 = lit_int_1))) => ((V29 = V30) | (V29 = V31) | (V30 = V31))))) & p_r(Y26, Y12) & ((?[V32 : dat, V33 : dat] : (dp_d(Y26, V32) & ((V32 = lit_int_1)) & dp_d(Y26, V33) & ((V33 = lit_int_1)) & (V32 != V33))) & (![V34 : dat, V35 : dat, V36 : dat] : ((dp_d(Y26, V34) & ((V34 = lit_int_1)) & dp_d(Y26, V35) & ((V35 = lit_int_1)) & dp_d(Y26, V36) & ((V36 = lit_int_1))) => ((V34 = V35) | (V34 = V36) | (V35 = V36)))))) => ((Y25 = Y26)))) & named(Z37) & p_r(X11, Z37) & p_r(Y12, Z37)) => (X11 = Y12)))).
