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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (c_B(X1) | (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_r(X1, Y2) & p_r(Y2, i_b) & p_r(X1, Y3) & p_r(Y3, i_b) & p_r(X1, Y4) & p_r(Y4, i_b)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))))))).
tff(ax_2, axiom, (![X5 : obj] : ~(c_B(X5) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(X5, Y6) & p_r(Y6, i_b) & p_r(X5, Y7) & p_r(Y7, i_b) & p_r(X5, Y8) & p_r(Y8, i_b)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => p_r(Y10, X9)))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj] : (p_r(Y12, X11) => ($false | $true)))).
tff(ax_5, axiom, (![X13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y14, X13) & p_s(Y15, X13)) => (Y14 = Y15)))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z26 : obj, W27 : dat] : ((named(X16) & named(Y17) & (![Y18 : obj] : ($true => ((?[V19 : dat] : (dp_d(Y18, V19) & ((V19 = lit_int_0) | (V19 = lit_int_1)))) & (![V20 : dat, V21 : dat] : ((dp_d(Y18, V20) & ((V20 = lit_int_0) | (V20 = lit_int_1)) & dp_d(Y18, V21) & ((V21 = lit_int_0) | (V21 = lit_int_1))) => ((V20 = V21))))))) & (![Y22 : obj] : ($true => ((?[V23 : dat] : (dp_d(Y22, V23) & ((V23 = lit_int_0) | (V23 = lit_int_1)))) & (![V24 : dat, V25 : dat] : ((dp_d(Y22, V24) & ((V24 = lit_int_0) | (V24 = lit_int_1)) & dp_d(Y22, V25) & ((V25 = lit_int_0) | (V25 = lit_int_1))) => ((V24 = V25))))))) & named(Z26) & p_r(Z26, X16) & p_r(Z26, Y17) & dp_d(X16, W27) & dp_d(Y17, W27)) => (X16 = Y17)))).
tff(ax_7, axiom, (~((?[V28 : dat] : ($false & dt_integer(V28)))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
