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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (![Y5 : obj] : ~(p_s(X3, Y5) & ((?[Y6 : obj, Y7 : obj] : (p_s(Y6, Y5) & $false & p_s(Y7, Y5) & $false & (Y6 != Y7))) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(Y8, Y5) & $false & p_s(Y9, Y5) & $false & p_s(Y10, Y5) & $false) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj] : (p_r(X11, Y12) => ((?[Y13 : obj, Y14 : obj] : (p_r(Y13, Y12) & (?[Y15 : obj] : (p_r(Y15, Y13) & p_s(Y15, i_a))) & p_r(Y14, Y12) & (?[Y16 : obj] : (p_r(Y16, Y14) & p_s(Y16, i_a))) & (Y13 != Y14))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y12) & (?[Y20 : obj] : (p_r(Y20, Y17) & p_s(Y20, i_a))) & p_r(Y18, Y12) & (?[Y21 : obj] : (p_r(Y21, Y18) & p_s(Y21, i_a))) & p_r(Y19, Y12) & (?[Y22 : obj] : (p_r(Y22, Y19) & p_s(Y22, i_a)))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj] : (p_s(Y24, X23) => ((?[Y25 : obj] : (p_r(Y25, Y24) & (?[V26 : dat] : (dp_d(Y25, V26) & ((V26 = lit_int_1)))))) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y24) & (?[V29 : dat] : (dp_d(Y27, V29) & ((V29 = lit_int_1)))) & p_r(Y28, Y24) & (?[V30 : dat] : (dp_d(Y28, V30) & ((V30 = lit_int_1))))) => ((Y27 = Y28)))))))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y32, X31) & p_s(Y33, X31)) => (Y32 = Y33)))).
tff(ax_6, axiom, (![X34 : obj, V35 : dat] : ~(dp_d(X34, V35) & $false))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
