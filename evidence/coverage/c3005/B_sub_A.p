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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => ((?[Y3 : obj, Y4 : obj] : (p_r(Y3, X1) & ((?[Y5 : obj, Y6 : obj] : (p_r(Y5, Y3) & p_r(Y5, i_b) & p_r(Y6, Y3) & p_r(Y6, i_b) & (Y5 != Y6))) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_r(Y7, Y3) & p_r(Y7, i_b) & p_r(Y8, Y3) & p_r(Y8, i_b) & p_r(Y9, Y3) & p_r(Y9, i_b)) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))) & p_r(Y4, X1) & ((?[Y10 : obj, Y11 : obj] : (p_r(Y10, Y4) & p_r(Y10, i_b) & p_r(Y11, Y4) & p_r(Y11, i_b) & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y4) & p_r(Y12, i_b) & p_r(Y13, Y4) & p_r(Y13, i_b) & p_r(Y14, Y4) & p_r(Y14, i_b)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & (Y3 != Y4))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, X1) & ((?[Y18 : obj, Y19 : obj] : (p_r(Y18, Y15) & p_r(Y18, i_b) & p_r(Y19, Y15) & p_r(Y19, i_b) & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, Y15) & p_r(Y20, i_b) & p_r(Y21, Y15) & p_r(Y21, i_b) & p_r(Y22, Y15) & p_r(Y22, i_b)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & p_r(Y16, X1) & ((?[Y23 : obj, Y24 : obj] : (p_r(Y23, Y16) & p_r(Y23, i_b) & p_r(Y24, Y16) & p_r(Y24, i_b) & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y16) & p_r(Y25, i_b) & p_r(Y26, Y16) & p_r(Y26, i_b) & p_r(Y27, Y16) & p_r(Y27, i_b)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & p_r(Y17, X1) & ((?[Y28 : obj, Y29 : obj] : (p_r(Y28, Y17) & p_r(Y28, i_b) & p_r(Y29, Y17) & p_r(Y29, i_b) & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, Y17) & p_r(Y30, i_b) & p_r(Y31, Y17) & p_r(Y31, i_b) & p_r(Y32, Y17) & p_r(Y32, i_b)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
tff(ax_2, axiom, (![X33 : obj, Y34 : obj] : (p_s(X33, Y34) => (![Y35 : obj] : ~(p_s(Y35, X33) & ((?[Y36 : obj] : (p_s(Y35, Y36) & $true)) & (![Y37 : obj, Y38 : obj] : ((p_s(Y35, Y37) & $true & p_s(Y35, Y38) & $true) => ((Y37 = Y38)))))))))).
tff(ax_3, axiom, (![X39 : obj, V40 : dat] : ~(dp_d(X39, V40) & $false))).
tff(ax_4, axiom, (![X41 : obj, V42 : dat] : ($false => ((dt_integer(V42) & dt_int_ge1(V42)) & $true)))).
tff(ax_5, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
