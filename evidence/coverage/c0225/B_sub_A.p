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
tff(ax_1, axiom, (![X1 : obj] : (((?[Y2 : obj] : (p_s(Y2, X1) & p_r(i_a, Y2))) & (![Y3 : obj, Y4 : obj] : ((p_s(Y3, X1) & p_r(i_a, Y3) & p_s(Y4, X1) & p_r(i_a, Y4)) => ((Y3 = Y4))))) <=> $false))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : ~(p_r(X5, Y6) & p_r(Y6, X5)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_r(X7, Y8) => (![Y9 : obj, Y10 : obj] : ((p_s(Y9, Y8) & (![V11 : dat] : (dp_d(Y9, V11) => dt_string(V11))) & p_s(Y10, Y8) & (![V12 : dat] : (dp_d(Y10, V12) => dt_string(V12)))) => ((Y9 = Y10))))))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj] : (p_s(Y14, X13) => (![Y15 : obj] : (p_r(Y15, Y14) => (?[Y16 : obj] : (p_s(Y15, Y16) & p_s(i_a, Y16)))))))).
tff(ax_5, axiom, (![X17 : obj, V18 : dat] : ($false => ((?[Y19 : obj] : (p_s(X17, Y19) & (![V20 : dat, V21 : dat, V22 : dat] : (($false & ((V20 = lit_int_0) | (V20 = lit_int_1)) & $false & ((V21 = lit_int_0) | (V21 = lit_int_1)) & $false & ((V22 = lit_int_0) | (V22 = lit_int_1))) => ((V20 = V21) | (V20 = V22) | (V21 = V22)))))) & (![Y23 : obj, Y24 : obj] : ((p_s(X17, Y23) & (![V25 : dat, V26 : dat, V27 : dat] : (($false & ((V25 = lit_int_0) | (V25 = lit_int_1)) & $false & ((V26 = lit_int_0) | (V26 = lit_int_1)) & $false & ((V27 = lit_int_0) | (V27 = lit_int_1))) => ((V25 = V26) | (V25 = V27) | (V26 = V27)))) & p_s(X17, Y24) & (![V28 : dat, V29 : dat, V30 : dat] : (($false & ((V28 = lit_int_0) | (V28 = lit_int_1)) & $false & ((V29 = lit_int_0) | (V29 = lit_int_1)) & $false & ((V30 = lit_int_0) | (V30 = lit_int_1))) => ((V28 = V29) | (V28 = V30) | (V29 = V30))))) => ((Y23 = Y24)))))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
