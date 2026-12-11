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
tff(ax_1, axiom, (![X1 : obj] : ~(dp_d(X1, lit_int_1) & ((?[Y2 : obj] : (p_s(X1, Y2) & ((Y2 = i_b)))) & (![Y3 : obj, Y4 : obj] : ((p_s(X1, Y3) & ((Y3 = i_b)) & p_s(X1, Y4) & ((Y4 = i_b))) => ((Y3 = Y4)))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(Y7, X5) & ((?[Y10 : obj] : (p_r(Y10, Y7) & p_s(i_b, Y10))) & (![Y11 : obj, Y12 : obj] : ((p_r(Y11, Y7) & p_s(i_b, Y11) & p_r(Y12, Y7) & p_s(i_b, Y12)) => ((Y11 = Y12))))) & p_s(Y8, X5) & ((?[Y13 : obj] : (p_r(Y13, Y8) & p_s(i_b, Y13))) & (![Y14 : obj, Y15 : obj] : ((p_r(Y14, Y8) & p_s(i_b, Y14) & p_r(Y15, Y8) & p_s(i_b, Y15)) => ((Y14 = Y15))))) & p_s(Y9, X5) & ((?[Y16 : obj] : (p_r(Y16, Y9) & p_s(i_b, Y16))) & (![Y17 : obj, Y18 : obj] : ((p_r(Y17, Y9) & p_s(i_b, Y17) & p_r(Y18, Y9) & p_s(i_b, Y18)) => ((Y17 = Y18)))))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))).
tff(ax_3, axiom, (![X19 : obj, Y20 : obj] : (p_s(X19, Y20) => (![Y21 : obj, Y22 : obj] : ((p_r(Y20, Y21) & (?[V23 : dat, V24 : dat] : ($false & dt_string(V23) & $false & dt_string(V24) & (V23 != V24))) & p_r(Y20, Y22) & (?[V25 : dat, V26 : dat] : ($false & dt_string(V25) & $false & dt_string(V26) & (V25 != V26)))) => ((Y21 = Y22))))))).
tff(ax_4, axiom, (![X27 : obj, Y28 : obj, Y29 : obj] : ((p_r(X27, Y28) & p_r(X27, Y29)) => (Y28 = Y29)))).
tff(ax_5, axiom, (![X30 : obj, Y31 : obj] : (p_r(X30, Y31) => p_r(Y31, X30)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
