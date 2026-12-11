% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (((?[Y2 : obj] : (p_s(Y2, X1) & $false)) & (![Y3 : obj, Y4 : obj] : ((p_s(Y3, X1) & $false & p_s(Y4, X1) & $false) => ((Y3 = Y4))))) | $false)))).
tff(ax_2, axiom, (![X5 : obj] : ~(((?[Y6 : obj] : (p_s(Y6, X5) & $false)) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, X5) & $false & p_s(Y8, X5) & $false) => ((Y7 = Y8))))) & $false))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_s(X9, Y10) => (?[Y11 : obj] : (p_s(Y11, X9) & (![Y12 : obj] : ~(p_s(Y12, Y11) & $false))))))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj] : (p_s(X13, Y14) => (![Y15 : obj, Y16 : obj] : ((p_r(Y15, Y14) & ((?[V17 : dat, V18 : dat] : ($false & ((V17 = lit_int_0) | (V17 = lit_int_1)) & $false & ((V18 = lit_int_0) | (V18 = lit_int_1)) & (V17 != V18))) & (![V19 : dat, V20 : dat, V21 : dat] : (($false & ((V19 = lit_int_0) | (V19 = lit_int_1)) & $false & ((V20 = lit_int_0) | (V20 = lit_int_1)) & $false & ((V21 = lit_int_0) | (V21 = lit_int_1))) => ((V19 = V20) | (V19 = V21) | (V20 = V21))))) & p_r(Y16, Y14) & ((?[V22 : dat, V23 : dat] : ($false & ((V22 = lit_int_0) | (V22 = lit_int_1)) & $false & ((V23 = lit_int_0) | (V23 = lit_int_1)) & (V22 != V23))) & (![V24 : dat, V25 : dat, V26 : dat] : (($false & ((V24 = lit_int_0) | (V24 = lit_int_1)) & $false & ((V25 = lit_int_0) | (V25 = lit_int_1)) & $false & ((V26 = lit_int_0) | (V26 = lit_int_1))) => ((V24 = V25) | (V24 = V26) | (V25 = V26)))))) => ((Y15 = Y16))))))).
tff(ax_5, axiom, (![X27 : obj, V28 : dat] : (dp_d(X27, V28) => ((dt_integer(V28) & dt_int_le0(V28)) | dt_integer(V28))))).
tff(ax_6, axiom, $false).
tff(ax_7, axiom, $false).
