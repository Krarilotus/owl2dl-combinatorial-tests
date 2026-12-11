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
tff(ax_1, axiom, (![X1 : obj] : (p_r(i_a, X1) => (?[Y2 : obj] : (p_s(Y2, X1) & ((Y2 = i_a))))))).
tff(ax_2, axiom, (![X3 : obj, X4 : obj, X5 : obj] : (($true & p_s(X4, X5)) => $true))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : ($false => $true))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : ($false => (((V9 = lit_int_0) | (V9 = lit_int_1)) | dt_string(V9))))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z28 : obj] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj] : ((p_r(Y12, X10) & (![V14 : dat, V15 : dat, V16 : dat] : ((dp_d(Y12, V14) & ((V14 = lit_int_1)) & dp_d(Y12, V15) & ((V15 = lit_int_1)) & dp_d(Y12, V16) & ((V16 = lit_int_1))) => ((V14 = V15) | (V14 = V16) | (V15 = V16)))) & p_r(Y13, X10) & (![V17 : dat, V18 : dat, V19 : dat] : ((dp_d(Y13, V17) & ((V17 = lit_int_1)) & dp_d(Y13, V18) & ((V18 = lit_int_1)) & dp_d(Y13, V19) & ((V19 = lit_int_1))) => ((V17 = V18) | (V17 = V19) | (V18 = V19))))) => ((Y12 = Y13)))) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, Y11) & (![V22 : dat, V23 : dat, V24 : dat] : ((dp_d(Y20, V22) & ((V22 = lit_int_1)) & dp_d(Y20, V23) & ((V23 = lit_int_1)) & dp_d(Y20, V24) & ((V24 = lit_int_1))) => ((V22 = V23) | (V22 = V24) | (V23 = V24)))) & p_r(Y21, Y11) & (![V25 : dat, V26 : dat, V27 : dat] : ((dp_d(Y21, V25) & ((V25 = lit_int_1)) & dp_d(Y21, V26) & ((V26 = lit_int_1)) & dp_d(Y21, V27) & ((V27 = lit_int_1))) => ((V25 = V26) | (V25 = V27) | (V26 = V27))))) => ((Y20 = Y21)))) & named(Z28) & p_r(Z28, X10) & p_r(Z28, Y11)) => (X10 = Y11)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
