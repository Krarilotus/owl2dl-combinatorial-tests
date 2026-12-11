% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (($true & (![V2 : dat] : ~($false & (dt_integer(V2) & dt_int_ge1(V2))))) | p_r(X1, i_a))))).
tff(ax_2, axiom, (![X3 : obj] : ~(($true & (![V4 : dat] : ~($false & (dt_integer(V4) & dt_int_ge1(V4))))) & p_r(X3, i_a)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ~(p_r(Y6, X5) & p_s(Y6, X5)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => ((?[Y9 : obj, Y10 : obj] : (p_s(Y9, X7) & (?[Y11 : obj] : (p_r(Y9, Y11) & ((Y11 = i_a) | (Y11 = i_b)))) & p_s(Y10, X7) & (?[Y12 : obj] : (p_r(Y10, Y12) & ((Y12 = i_a) | (Y12 = i_b)))) & (Y9 != Y10))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, X7) & (?[Y16 : obj] : (p_r(Y13, Y16) & ((Y16 = i_a) | (Y16 = i_b)))) & p_s(Y14, X7) & (?[Y17 : obj] : (p_r(Y14, Y17) & ((Y17 = i_a) | (Y17 = i_b)))) & p_s(Y15, X7) & (?[Y18 : obj] : (p_r(Y15, Y18) & ((Y18 = i_a) | (Y18 = i_b))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj] : (p_r(Y20, X19) => ($true & (![Y21 : obj] : ~(p_s(Y20, Y21) & ((?[Y22 : obj, Y23 : obj] : (p_r(Y22, Y21) & p_s(Y22, Y22) & p_r(Y23, Y21) & p_s(Y23, Y23) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y21) & p_s(Y24, Y24) & p_r(Y25, Y21) & p_s(Y25, Y25) & p_r(Y26, Y21) & p_s(Y26, Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))))))))).
tff(ax_6, axiom, (![X27 : obj] : ~(p_s(X27, X27)))).
tff(ax_7, axiom, p_s(i_a, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
