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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) <=> $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (p_s(i_a, X3) & ((X3 = i_a)))))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ($false => (?[Y7 : obj] : (p_r(Y7, X5) & (![Y8 : obj] : (p_s(Y8, Y7) => $false))))))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, W15 : dat] : ((named(X9) & named(Y10) & (?[Y11 : obj] : ($true & (?[Y12 : obj] : (p_s(Y12, Y11) & ((Y12 = i_b)))))) & (?[Y13 : obj] : ($true & (?[Y14 : obj] : (p_s(Y14, Y13) & ((Y14 = i_b)))))) & dp_d(X9, W15) & dp_d(Y10, W15)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z30 : obj, W31 : dat] : ((named(X16) & named(Y17) & (![Y18 : obj] : (p_s(Y18, X16) => ((?[V19 : dat, V20 : dat] : (dp_d(Y18, V19) & ((V19 = lit_int_0) | (V19 = lit_int_1)) & dp_d(Y18, V20) & ((V20 = lit_int_0) | (V20 = lit_int_1)) & (V19 != V20))) & (![V21 : dat, V22 : dat, V23 : dat] : ((dp_d(Y18, V21) & ((V21 = lit_int_0) | (V21 = lit_int_1)) & dp_d(Y18, V22) & ((V22 = lit_int_0) | (V22 = lit_int_1)) & dp_d(Y18, V23) & ((V23 = lit_int_0) | (V23 = lit_int_1))) => ((V21 = V22) | (V21 = V23) | (V22 = V23))))))) & (![Y24 : obj] : (p_s(Y24, Y17) => ((?[V25 : dat, V26 : dat] : (dp_d(Y24, V25) & ((V25 = lit_int_0) | (V25 = lit_int_1)) & dp_d(Y24, V26) & ((V26 = lit_int_0) | (V26 = lit_int_1)) & (V25 != V26))) & (![V27 : dat, V28 : dat, V29 : dat] : ((dp_d(Y24, V27) & ((V27 = lit_int_0) | (V27 = lit_int_1)) & dp_d(Y24, V28) & ((V28 = lit_int_0) | (V28 = lit_int_1)) & dp_d(Y24, V29) & ((V29 = lit_int_0) | (V29 = lit_int_1))) => ((V27 = V28) | (V27 = V29) | (V28 = V29))))))) & named(Z30) & p_s(Z30, X16) & p_s(Z30, Y17) & dp_d(X16, W31) & dp_d(Y17, W31)) => (X16 = Y17)))).
tff(ax_6, axiom, $false).
