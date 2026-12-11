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
tff(ax_1, axiom, (![X1 : obj] : ((~($false)) <=> $true))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj] : (p_s(X2, Y3) => (![Y4 : obj] : ~(p_r(X2, Y4) & $true))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => (?[Y7 : obj] : ($false & ((?[Y8 : obj, Y9 : obj] : (p_r(Y7, Y8) & p_r(Y8, Y8) & p_r(Y7, Y9) & p_r(Y9, Y9) & (Y8 != Y9))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(Y7, Y10) & p_r(Y10, Y10) & p_r(Y7, Y11) & p_r(Y11, Y11) & p_r(Y7, Y12) & p_r(Y12, Y12)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))))))))).
tff(ax_4, axiom, (![X13 : obj] : ~(p_r(X13, X13)))).
tff(ax_5, axiom, (![X14 : obj, V15 : dat] : (dp_d(X14, V15) <=> $false))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z28 : obj] : ((named(X16) & named(Y17) & ((?[V18 : dat, V19 : dat] : (dp_d(X16, V18) & (~(dt_string(V18))) & dp_d(X16, V19) & (~(dt_string(V19))) & (V18 != V19))) & (![V20 : dat, V21 : dat, V22 : dat] : ((dp_d(X16, V20) & (~(dt_string(V20))) & dp_d(X16, V21) & (~(dt_string(V21))) & dp_d(X16, V22) & (~(dt_string(V22)))) => ((V20 = V21) | (V20 = V22) | (V21 = V22))))) & ((?[V23 : dat, V24 : dat] : (dp_d(Y17, V23) & (~(dt_string(V23))) & dp_d(Y17, V24) & (~(dt_string(V24))) & (V23 != V24))) & (![V25 : dat, V26 : dat, V27 : dat] : ((dp_d(Y17, V25) & (~(dt_string(V25))) & dp_d(Y17, V26) & (~(dt_string(V26))) & dp_d(Y17, V27) & (~(dt_string(V27)))) => ((V25 = V26) | (V25 = V27) | (V26 = V27))))) & named(Z28) & p_r(Z28, X16) & p_r(Z28, Y17)) => (X16 = Y17)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
