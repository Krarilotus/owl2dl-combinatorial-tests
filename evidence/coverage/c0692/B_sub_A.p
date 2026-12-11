% Question: B_sub_A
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ((?[Y3 : obj, Y4 : obj] : (p_s(Y3, Y2) & ((?[V5 : dat, V6 : dat] : ($false & dt_string(V5) & $false & dt_string(V6) & (V5 != V6))) & (![V7 : dat, V8 : dat, V9 : dat] : (($false & dt_string(V7) & $false & dt_string(V8) & $false & dt_string(V9)) => ((V7 = V8) | (V7 = V9) | (V8 = V9))))) & p_s(Y4, Y2) & ((?[V10 : dat, V11 : dat] : ($false & dt_string(V10) & $false & dt_string(V11) & (V10 != V11))) & (![V12 : dat, V13 : dat, V14 : dat] : (($false & dt_string(V12) & $false & dt_string(V13) & $false & dt_string(V14)) => ((V12 = V13) | (V12 = V14) | (V13 = V14))))) & (Y3 != Y4))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, Y2) & ((?[V18 : dat, V19 : dat] : ($false & dt_string(V18) & $false & dt_string(V19) & (V18 != V19))) & (![V20 : dat, V21 : dat, V22 : dat] : (($false & dt_string(V20) & $false & dt_string(V21) & $false & dt_string(V22)) => ((V20 = V21) | (V20 = V22) | (V21 = V22))))) & p_s(Y16, Y2) & ((?[V23 : dat, V24 : dat] : ($false & dt_string(V23) & $false & dt_string(V24) & (V23 != V24))) & (![V25 : dat, V26 : dat, V27 : dat] : (($false & dt_string(V25) & $false & dt_string(V26) & $false & dt_string(V27)) => ((V25 = V26) | (V25 = V27) | (V26 = V27))))) & p_s(Y17, Y2) & ((?[V28 : dat, V29 : dat] : ($false & dt_string(V28) & $false & dt_string(V29) & (V28 != V29))) & (![V30 : dat, V31 : dat, V32 : dat] : (($false & dt_string(V30) & $false & dt_string(V31) & $false & dt_string(V32)) => ((V30 = V31) | (V30 = V32) | (V31 = V32)))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
tff(ax_2, axiom, (![X33 : obj, Y34 : obj, Z35 : obj] : ((p_r(Y34, X33) & p_r(Z35, Y34)) => p_r(Z35, X33)))).
tff(ax_3, axiom, (![X36 : obj, V37 : dat] : (dp_d(X36, V37) <=> $false))).
tff(ax_4, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
