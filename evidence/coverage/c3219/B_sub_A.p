% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_s(X2, X1) & $true) => p_r(X1, X3)))).
tff(ax_2, axiom, (![X4 : obj, X5 : obj, Y6 : obj] : ((p_s(X4, Y6) & p_s(X5, Y6)) => (X4 = X5)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj, Z13 : obj] : ((named(X7) & named(Y8) & (![Y9 : obj] : (p_s(Y9, X7) => (![Y10 : obj] : (p_s(Y10, Y9) => $false)))) & (![Y11 : obj] : (p_s(Y11, Y8) => (![Y12 : obj] : (p_s(Y12, Y11) => $false)))) & named(Z13) & p_r(X7, Z13) & p_r(Y8, Z13)) => (X7 = Y8)))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj, Z32 : obj] : ((named(X14) & named(Y15) & (?[Y16 : obj, Y17 : obj] : (p_s(Y16, X14) & (![V18 : dat, V19 : dat, V20 : dat] : (($false & ((V18 = lit_int_0) | (V18 = lit_int_1)) & $false & ((V19 = lit_int_0) | (V19 = lit_int_1)) & $false & ((V20 = lit_int_0) | (V20 = lit_int_1))) => ((V18 = V19) | (V18 = V20) | (V19 = V20)))) & p_s(Y17, X14) & (![V21 : dat, V22 : dat, V23 : dat] : (($false & ((V21 = lit_int_0) | (V21 = lit_int_1)) & $false & ((V22 = lit_int_0) | (V22 = lit_int_1)) & $false & ((V23 = lit_int_0) | (V23 = lit_int_1))) => ((V21 = V22) | (V21 = V23) | (V22 = V23)))) & (Y16 != Y17))) & (?[Y24 : obj, Y25 : obj] : (p_s(Y24, Y15) & (![V26 : dat, V27 : dat, V28 : dat] : (($false & ((V26 = lit_int_0) | (V26 = lit_int_1)) & $false & ((V27 = lit_int_0) | (V27 = lit_int_1)) & $false & ((V28 = lit_int_0) | (V28 = lit_int_1))) => ((V26 = V27) | (V26 = V28) | (V27 = V28)))) & p_s(Y25, Y15) & (![V29 : dat, V30 : dat, V31 : dat] : (($false & ((V29 = lit_int_0) | (V29 = lit_int_1)) & $false & ((V30 = lit_int_0) | (V30 = lit_int_1)) & $false & ((V31 = lit_int_0) | (V31 = lit_int_1))) => ((V29 = V30) | (V29 = V31) | (V30 = V31)))) & (Y24 != Y25))) & named(Z32) & p_s(X14, Z32) & p_s(Y15, Z32)) => (X14 = Y15)))).
tff(ax_5, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
