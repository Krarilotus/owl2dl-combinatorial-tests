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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => ~(p_s(Y2, X1))))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : (dp_d(X3, V4) => (?[Y5 : obj] : (p_r(X3, Y5) & (?[Y6 : obj] : ($true & $true))))))).
tff(ax_3, axiom, (![X7 : obj, V8 : dat] : ($false => (![Y9 : obj, Y10 : obj] : ((p_s(Y9, X7) & (![Y11 : obj] : ~(p_s(Y9, Y11) & $true)) & p_s(Y10, X7) & (![Y12 : obj] : ~(p_s(Y10, Y12) & $true))) => ((Y9 = Y10))))))).
tff(ax_4, axiom, (![V13 : dat] : (dt_def_dt(V13) <=> (((V13 = lit_int_0)) | (dt_integer(V13) & dt_int_ge1(V13)))))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, W34 : dat] : ((named(X14) & named(Y15) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y16, X14) & (![V19 : dat, V20 : dat] : ((dp_d(Y16, V19) & ((V19 = lit_int_0) | (V19 = lit_int_1)) & dp_d(Y16, V20) & ((V20 = lit_int_0) | (V20 = lit_int_1))) => ((V19 = V20)))) & p_r(Y17, X14) & (![V21 : dat, V22 : dat] : ((dp_d(Y17, V21) & ((V21 = lit_int_0) | (V21 = lit_int_1)) & dp_d(Y17, V22) & ((V22 = lit_int_0) | (V22 = lit_int_1))) => ((V21 = V22)))) & p_r(Y18, X14) & (![V23 : dat, V24 : dat] : ((dp_d(Y18, V23) & ((V23 = lit_int_0) | (V23 = lit_int_1)) & dp_d(Y18, V24) & ((V24 = lit_int_0) | (V24 = lit_int_1))) => ((V23 = V24))))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y15) & (![V28 : dat, V29 : dat] : ((dp_d(Y25, V28) & ((V28 = lit_int_0) | (V28 = lit_int_1)) & dp_d(Y25, V29) & ((V29 = lit_int_0) | (V29 = lit_int_1))) => ((V28 = V29)))) & p_r(Y26, Y15) & (![V30 : dat, V31 : dat] : ((dp_d(Y26, V30) & ((V30 = lit_int_0) | (V30 = lit_int_1)) & dp_d(Y26, V31) & ((V31 = lit_int_0) | (V31 = lit_int_1))) => ((V30 = V31)))) & p_r(Y27, Y15) & (![V32 : dat, V33 : dat] : ((dp_d(Y27, V32) & ((V32 = lit_int_0) | (V32 = lit_int_1)) & dp_d(Y27, V33) & ((V33 = lit_int_0) | (V33 = lit_int_1))) => ((V32 = V33))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & dp_d(X14, W34) & dp_d(Y15, W34)) => (X14 = Y15)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
