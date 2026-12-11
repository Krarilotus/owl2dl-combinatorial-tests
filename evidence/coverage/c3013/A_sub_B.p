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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(Y3, X1) & $true & p_s(Y4, X1) & $true & p_s(Y5, X1) & $true) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X6 : obj, Y7 : obj] : (p_s(X6, Y7) => (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(Y8, Y7) & ((?[Y11 : obj, Y12 : obj] : (p_r(Y11, Y8) & c_B(Y11) & p_r(Y12, Y8) & c_B(Y12) & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y13, Y8) & c_B(Y13) & p_r(Y14, Y8) & c_B(Y14) & p_r(Y15, Y8) & c_B(Y15)) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & p_r(Y9, Y7) & ((?[Y16 : obj, Y17 : obj] : (p_r(Y16, Y9) & c_B(Y16) & p_r(Y17, Y9) & c_B(Y17) & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y9) & c_B(Y18) & p_r(Y19, Y9) & c_B(Y19) & p_r(Y20, Y9) & c_B(Y20)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & p_r(Y10, Y7) & ((?[Y21 : obj, Y22 : obj] : (p_r(Y21, Y10) & c_B(Y21) & p_r(Y22, Y10) & c_B(Y22) & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, Y10) & c_B(Y23) & p_r(Y24, Y10) & c_B(Y24) & p_r(Y25, Y10) & c_B(Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))))).
tff(ax_3, axiom, (![X26 : obj, Y27 : obj, Z28 : obj] : (($false & $false) => $false))).
tff(ax_4, axiom, (![X29 : obj, V30 : dat] : (dp_d(X29, V30) <=> $false))).
tff(ax_5, axiom, (![Y31 : obj, Y32 : obj] : ((p_s(Y31, i_a) & ((?[V33 : dat] : ($false & ((V33 = lit_int_1)))) & (![V34 : dat, V35 : dat] : (($false & ((V34 = lit_int_1)) & $false & ((V35 = lit_int_1))) => ((V34 = V35))))) & p_s(Y32, i_a) & ((?[V36 : dat] : ($false & ((V36 = lit_int_1)))) & (![V37 : dat, V38 : dat] : (($false & ((V37 = lit_int_1)) & $false & ((V38 = lit_int_1))) => ((V37 = V38)))))) => ((Y31 = Y32))))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
