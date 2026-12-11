% Question: B_sub_A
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
tff(ax_1, axiom, (![X1 : obj] : (((?[Y2 : obj] : (p_s(Y2, X1) & $true)) & (![Y3 : obj, Y4 : obj] : ((p_s(Y3, X1) & $true & p_s(Y4, X1) & $true) => ((Y3 = Y4))))) <=> $false))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => ((?[Y7 : obj] : (p_r(Y7, X5) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(Y7, Y8) & p_s(Y8, i_b) & p_s(Y7, Y9) & p_s(Y9, i_b) & p_s(Y7, Y10) & p_s(Y10, i_b)) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))))) & (![Y11 : obj, Y12 : obj] : ((p_r(Y11, X5) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y11, Y13) & p_s(Y13, i_b) & p_s(Y11, Y14) & p_s(Y14, i_b) & p_s(Y11, Y15) & p_s(Y15, i_b)) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))) & p_r(Y12, X5) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y12, Y16) & p_s(Y16, i_b) & p_s(Y12, Y17) & p_s(Y17, i_b) & p_s(Y12, Y18) & p_s(Y18, i_b)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) => ((Y11 = Y12)))))))).
tff(ax_3, axiom, (![X19 : obj, Y20 : obj] : ($false => (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, X19) & (?[V24 : dat] : ($false & dt_string(V24))) & p_s(Y22, X19) & (?[V25 : dat] : ($false & dt_string(V25))) & p_s(Y23, X19) & (?[V26 : dat] : ($false & dt_string(V26)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))))).
tff(ax_4, axiom, (![X27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y28, X27) & p_r(Y29, X27)) => (Y28 = Y29)))).
tff(ax_5, axiom, (![X30 : obj, X31 : obj, Y32 : obj] : ((p_s(Y32, X30) & p_s(Y32, X31)) => (X30 = X31)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
