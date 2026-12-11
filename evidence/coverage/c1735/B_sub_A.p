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
tff(ax_1, axiom, (![X1 : obj] : (((?[Y2 : obj] : (p_r(Y2, X1) & p_r(Y2, i_a))) & (![Y3 : obj, Y4 : obj] : ((p_r(Y3, X1) & p_r(Y3, i_a) & p_r(Y4, X1) & p_r(Y4, i_a)) => ((Y3 = Y4))))) => dp_d(X1, lit_int_1)))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : ($true <=> p_s(Y6, X5)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_r(X7, Y8) => ((?[Y9 : obj, Y10 : obj] : (p_r(X7, Y9) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y11, Y9) & ((Y11 = i_b)) & p_r(Y12, Y9) & ((Y12 = i_b)) & p_r(Y13, Y9) & ((Y13 = i_b))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))) & p_r(X7, Y10) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y14, Y10) & ((Y14 = i_b)) & p_r(Y15, Y10) & ((Y15 = i_b)) & p_r(Y16, Y10) & ((Y16 = i_b))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & (Y9 != Y10))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(X7, Y17) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, Y17) & ((Y20 = i_b)) & p_r(Y21, Y17) & ((Y21 = i_b)) & p_r(Y22, Y17) & ((Y22 = i_b))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & p_r(X7, Y18) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, Y18) & ((Y23 = i_b)) & p_r(Y24, Y18) & ((Y24 = i_b)) & p_r(Y25, Y18) & ((Y25 = i_b))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & p_r(X7, Y19) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y19) & ((Y26 = i_b)) & p_r(Y27, Y19) & ((Y27 = i_b)) & p_r(Y28, Y19) & ((Y28 = i_b))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
tff(ax_4, axiom, (![X29 : obj, Y30 : obj] : (p_s(Y30, X29) => (![Y31 : obj] : ~(p_r(Y31, Y30) & (![V32 : dat, V33 : dat, V34 : dat] : ((dp_d(Y31, V32) & dt_string(V32) & dp_d(Y31, V33) & dt_string(V33) & dp_d(Y31, V34) & dt_string(V34)) => ((V32 = V33) | (V32 = V34) | (V33 = V34))))))))).
tff(ax_5, axiom, (![X35 : obj, Y36 : obj] : (p_r(X35, Y36) => ~(p_r(Y36, X35))))).
tff(ax_6, axiom, (![X37 : obj, V38 : dat] : ($false => (((V38 = lit_int_0) | (V38 = lit_int_1)) | dt_integer(V38))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
