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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X2, X1) & p_r(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($true => ((?[Y6 : obj] : (p_r(Y6, Y5) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_r(Y6, Y7) & ((Y7 = i_a) | (Y7 = i_b)) & p_r(Y6, Y8) & ((Y8 = i_a) | (Y8 = i_b)) & p_r(Y6, Y9) & ((Y9 = i_a) | (Y9 = i_b))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))) & (![Y10 : obj, Y11 : obj] : ((p_r(Y10, Y5) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y10, Y12) & ((Y12 = i_a) | (Y12 = i_b)) & p_r(Y10, Y13) & ((Y13 = i_a) | (Y13 = i_b)) & p_r(Y10, Y14) & ((Y14 = i_a) | (Y14 = i_b))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & p_r(Y11, Y5) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y11, Y15) & ((Y15 = i_a) | (Y15 = i_b)) & p_r(Y11, Y16) & ((Y16 = i_a) | (Y16 = i_b)) & p_r(Y11, Y17) & ((Y17 = i_a) | (Y17 = i_b))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) => ((Y10 = Y11)))))))).
tff(ax_3, axiom, (![X18 : obj, Y19 : obj] : (p_s(Y19, X18) => (?[Y20 : obj] : ($false & (![V21 : dat] : (dp_d(Y20, V21) => dt_integer(V21)))))))).
tff(ax_4, axiom, (![X22 : obj, X23 : obj, Y24 : obj] : ((p_s(Y24, X22) & p_s(Y24, X23)) => (X22 = X23)))).
tff(ax_5, axiom, (![X25 : obj, V26 : dat] : ($false => $true))).
tff(ax_6, axiom, ($true & (![Y27 : obj] : ~(p_r(i_a, Y27) & ($true & (![Y28 : obj] : ~(p_s(Y28, Y27) & $false))))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
