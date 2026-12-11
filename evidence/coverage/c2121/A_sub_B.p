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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : ($false => $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z35 : obj, W36 : dat] : ((named(X3) & named(Y4) & ((?[Y5 : obj, Y6 : obj] : (p_r(Y5, X3) & (?[V7 : dat, V8 : dat] : (dp_d(Y5, V7) & ((V7 = lit_int_0) | (V7 = lit_int_1)) & dp_d(Y5, V8) & ((V8 = lit_int_0) | (V8 = lit_int_1)) & (V7 != V8))) & p_r(Y6, X3) & (?[V9 : dat, V10 : dat] : (dp_d(Y6, V9) & ((V9 = lit_int_0) | (V9 = lit_int_1)) & dp_d(Y6, V10) & ((V10 = lit_int_0) | (V10 = lit_int_1)) & (V9 != V10))) & (Y5 != Y6))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y11, X3) & (?[V14 : dat, V15 : dat] : (dp_d(Y11, V14) & ((V14 = lit_int_0) | (V14 = lit_int_1)) & dp_d(Y11, V15) & ((V15 = lit_int_0) | (V15 = lit_int_1)) & (V14 != V15))) & p_r(Y12, X3) & (?[V16 : dat, V17 : dat] : (dp_d(Y12, V16) & ((V16 = lit_int_0) | (V16 = lit_int_1)) & dp_d(Y12, V17) & ((V17 = lit_int_0) | (V17 = lit_int_1)) & (V16 != V17))) & p_r(Y13, X3) & (?[V18 : dat, V19 : dat] : (dp_d(Y13, V18) & ((V18 = lit_int_0) | (V18 = lit_int_1)) & dp_d(Y13, V19) & ((V19 = lit_int_0) | (V19 = lit_int_1)) & (V18 != V19)))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))) & ((?[Y20 : obj, Y21 : obj] : (p_r(Y20, Y4) & (?[V22 : dat, V23 : dat] : (dp_d(Y20, V22) & ((V22 = lit_int_0) | (V22 = lit_int_1)) & dp_d(Y20, V23) & ((V23 = lit_int_0) | (V23 = lit_int_1)) & (V22 != V23))) & p_r(Y21, Y4) & (?[V24 : dat, V25 : dat] : (dp_d(Y21, V24) & ((V24 = lit_int_0) | (V24 = lit_int_1)) & dp_d(Y21, V25) & ((V25 = lit_int_0) | (V25 = lit_int_1)) & (V24 != V25))) & (Y20 != Y21))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y4) & (?[V29 : dat, V30 : dat] : (dp_d(Y26, V29) & ((V29 = lit_int_0) | (V29 = lit_int_1)) & dp_d(Y26, V30) & ((V30 = lit_int_0) | (V30 = lit_int_1)) & (V29 != V30))) & p_r(Y27, Y4) & (?[V31 : dat, V32 : dat] : (dp_d(Y27, V31) & ((V31 = lit_int_0) | (V31 = lit_int_1)) & dp_d(Y27, V32) & ((V32 = lit_int_0) | (V32 = lit_int_1)) & (V31 != V32))) & p_r(Y28, Y4) & (?[V33 : dat, V34 : dat] : (dp_d(Y28, V33) & ((V33 = lit_int_0) | (V33 = lit_int_1)) & dp_d(Y28, V34) & ((V34 = lit_int_0) | (V34 = lit_int_1)) & (V33 != V34)))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & named(Z35) & $true & $true & dp_d(X3, W36) & dp_d(Y4, W36)) => (X3 = Y4)))).
tff(ax_3, axiom, dp_d(i_a, lit_int_0)).
tff(ax_4, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
