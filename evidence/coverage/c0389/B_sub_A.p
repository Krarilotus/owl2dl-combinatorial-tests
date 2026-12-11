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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false <=> $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => ((?[Y5 : obj, Y6 : obj] : (p_r(Y4, Y5) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(Y5, Y7) & p_s(i_b, Y7) & p_s(Y5, Y8) & p_s(i_b, Y8) & p_s(Y5, Y9) & p_s(i_b, Y9)) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))) & p_r(Y4, Y6) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y6, Y10) & p_s(i_b, Y10) & p_s(Y6, Y11) & p_s(i_b, Y11) & p_s(Y6, Y12) & p_s(i_b, Y12)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))) & (Y5 != Y6))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y4, Y13) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y13, Y16) & p_s(i_b, Y16) & p_s(Y13, Y17) & p_s(i_b, Y17) & p_s(Y13, Y18) & p_s(i_b, Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & p_r(Y4, Y14) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y14, Y19) & p_s(i_b, Y19) & p_s(Y14, Y20) & p_s(i_b, Y20) & p_s(Y14, Y21) & p_s(i_b, Y21)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))) & p_r(Y4, Y15) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y15, Y22) & p_s(i_b, Y22) & p_s(Y15, Y23) & p_s(i_b, Y23) & p_s(Y15, Y24) & p_s(i_b, Y24)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))))).
tff(ax_3, axiom, (![X25 : obj, Y26 : obj] : (p_s(X25, Y26) => p_s(Y26, X25)))).
tff(ax_4, axiom, (![V27 : dat] : (dt_def_dt(V27) <=> (dt_integer(V27) | dt_string(V27))))).
tff(ax_5, axiom, (![Y28 : obj] : (p_s(i_b, Y28) => (![V29 : dat, V30 : dat] : (($false & dt_def_dt(V29) & $false & dt_def_dt(V30)) => ((V29 = V30))))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
