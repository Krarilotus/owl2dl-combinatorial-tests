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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => ($true & (![Y3 : obj] : ~(p_s(Y2, Y3) & $true)))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) => ((?[Y6 : obj] : (p_r(Y6, Y5) & ((?[V7 : dat] : (dp_d(Y6, V7) & ((V7 = lit_int_0) | (V7 = lit_int_1)))) & (![V8 : dat, V9 : dat] : ((dp_d(Y6, V8) & ((V8 = lit_int_0) | (V8 = lit_int_1)) & dp_d(Y6, V9) & ((V9 = lit_int_0) | (V9 = lit_int_1))) => ((V8 = V9))))))) & (![Y10 : obj, Y11 : obj] : ((p_r(Y10, Y5) & ((?[V12 : dat] : (dp_d(Y10, V12) & ((V12 = lit_int_0) | (V12 = lit_int_1)))) & (![V13 : dat, V14 : dat] : ((dp_d(Y10, V13) & ((V13 = lit_int_0) | (V13 = lit_int_1)) & dp_d(Y10, V14) & ((V14 = lit_int_0) | (V14 = lit_int_1))) => ((V13 = V14))))) & p_r(Y11, Y5) & ((?[V15 : dat] : (dp_d(Y11, V15) & ((V15 = lit_int_0) | (V15 = lit_int_1)))) & (![V16 : dat, V17 : dat] : ((dp_d(Y11, V16) & ((V16 = lit_int_0) | (V16 = lit_int_1)) & dp_d(Y11, V17) & ((V17 = lit_int_0) | (V17 = lit_int_1))) => ((V16 = V17)))))) => ((Y10 = Y11)))))))).
tff(ax_3, axiom, (![X18 : obj, Y19 : obj] : (p_s(Y19, X18) => (?[Y20 : obj, Y21 : obj] : (p_s(Y20, Y19) & (![V22 : dat] : ($false => ((V22 = lit_int_1)))) & p_s(Y21, Y19) & (![V23 : dat] : ($false => ((V23 = lit_int_1)))) & (Y20 != Y21)))))).
tff(ax_4, axiom, (![X24 : obj, X25 : obj, Y26 : obj] : ((p_r(Y26, X24) & p_r(Y26, X25)) => (X24 = X25)))).
tff(ax_5, axiom, (![X27 : obj, Y28 : obj] : ($true => $true))).
tff(ax_6, axiom, (![X29 : obj, V30 : dat] : ($false => (c_A(X29) | p_r(X29, i_b))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
