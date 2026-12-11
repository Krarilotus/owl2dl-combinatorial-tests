% Question: A_sub_B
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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (((?[V2 : dat, V3 : dat] : (dp_d(X1, V2) & ((V2 = lit_int_0)) & dp_d(X1, V3) & ((V3 = lit_int_0)) & (V2 != V3))) & (![V4 : dat, V5 : dat, V6 : dat] : ((dp_d(X1, V4) & ((V4 = lit_int_0)) & dp_d(X1, V5) & ((V5 = lit_int_0)) & dp_d(X1, V6) & ((V6 = lit_int_0))) => ((V4 = V5) | (V4 = V6) | (V5 = V6))))) | p_r(X1, i_a))))).
tff(ax_2, axiom, (![X7 : obj] : ~(((?[V8 : dat, V9 : dat] : (dp_d(X7, V8) & ((V8 = lit_int_0)) & dp_d(X7, V9) & ((V9 = lit_int_0)) & (V8 != V9))) & (![V10 : dat, V11 : dat, V12 : dat] : ((dp_d(X7, V10) & ((V10 = lit_int_0)) & dp_d(X7, V11) & ((V11 = lit_int_0)) & dp_d(X7, V12) & ((V12 = lit_int_0))) => ((V10 = V11) | (V10 = V12) | (V11 = V12))))) & p_r(X7, i_a)))).
tff(ax_3, axiom, (![X13 : obj, Y14 : obj] : (p_s(X13, Y14) => (?[Y15 : obj, Y16 : obj] : (p_r(Y15, X13) & (~(((Y15 = i_b)))) & p_r(Y16, X13) & (~(((Y16 = i_b)))) & (Y15 != Y16)))))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj] : (p_s(Y18, X17) => ((?[Y19 : obj] : (p_r(Y19, Y18) & (![V20 : dat, V21 : dat, V22 : dat] : (($false & dt_integer(V20) & $false & dt_integer(V21) & $false & dt_integer(V22)) => ((V20 = V21) | (V20 = V22) | (V21 = V22)))))) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, Y18) & (![V25 : dat, V26 : dat, V27 : dat] : (($false & dt_integer(V25) & $false & dt_integer(V26) & $false & dt_integer(V27)) => ((V25 = V26) | (V25 = V27) | (V26 = V27)))) & p_r(Y24, Y18) & (![V28 : dat, V29 : dat, V30 : dat] : (($false & dt_integer(V28) & $false & dt_integer(V29) & $false & dt_integer(V30)) => ((V28 = V29) | (V28 = V30) | (V29 = V30))))) => ((Y23 = Y24)))))))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z33 : obj] : ((p_s(Y32, X31) & p_s(Z33, Y32)) => p_s(Z33, X31)))).
tff(ax_6, axiom, (![X34 : obj, V35 : dat, V36 : dat] : ((dp_d(X34, V35) & dp_d(X34, V36)) => (V35 = V36)))).
tff(ax_7, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
