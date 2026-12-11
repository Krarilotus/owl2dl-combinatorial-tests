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
tff(ax_1, axiom, (![X1 : obj] : ($true => (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_s(Y2, X1) & p_r(i_a, Y2) & p_s(Y3, X1) & p_r(i_a, Y3) & p_s(Y4, X1) & p_r(i_a, Y4)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => ((?[Y7 : obj] : (p_r(Y7, X5) & (![V8 : dat, V9 : dat, V10 : dat] : ((dp_d(Y7, V8) & ((V8 = lit_int_1)) & dp_d(Y7, V9) & ((V9 = lit_int_1)) & dp_d(Y7, V10) & ((V10 = lit_int_1))) => ((V8 = V9) | (V8 = V10) | (V9 = V10)))))) & (![Y11 : obj, Y12 : obj] : ((p_r(Y11, X5) & (![V13 : dat, V14 : dat, V15 : dat] : ((dp_d(Y11, V13) & ((V13 = lit_int_1)) & dp_d(Y11, V14) & ((V14 = lit_int_1)) & dp_d(Y11, V15) & ((V15 = lit_int_1))) => ((V13 = V14) | (V13 = V15) | (V14 = V15)))) & p_r(Y12, X5) & (![V16 : dat, V17 : dat, V18 : dat] : ((dp_d(Y12, V16) & ((V16 = lit_int_1)) & dp_d(Y12, V17) & ((V17 = lit_int_1)) & dp_d(Y12, V18) & ((V18 = lit_int_1))) => ((V16 = V17) | (V16 = V18) | (V17 = V18))))) => ((Y11 = Y12)))))))).
tff(ax_3, axiom, (![X19 : obj, Y20 : obj] : (p_r(Y20, X19) => (?[V21 : dat] : (dp_d(Y20, V21) & (~(dt_integer(V21)))))))).
tff(ax_4, axiom, (![X22 : obj, Y23 : obj, Y24 : obj] : ((p_r(X22, Y23) & p_r(X22, Y24)) => (Y23 = Y24)))).
tff(ax_5, axiom, (![X25 : obj] : p_r(X25, X25))).
tff(ax_6, axiom, ((?[Y26 : obj] : (p_s(i_b, Y26) & (![Y27 : obj] : ($true => p_s(Y27, Y27))))) & (![Y28 : obj, Y29 : obj] : ((p_s(i_b, Y28) & (![Y30 : obj] : ($true => p_s(Y30, Y30))) & p_s(i_b, Y29) & (![Y31 : obj] : ($true => p_s(Y31, Y31)))) => ((Y28 = Y29)))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
