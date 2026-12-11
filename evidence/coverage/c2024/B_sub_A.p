% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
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
tff(named_def, axiom, ![X : obj] : (named(X) <=> ((X = i_a) | (X = i_b)))).
tff(ax_1, axiom, (![X1 : obj] : ~(((?[Y2 : obj, Y3 : obj] : (p_r(Y2, X1) & ((Y2 = i_a) | (Y2 = i_b)) & p_r(Y3, X1) & ((Y3 = i_a) | (Y3 = i_b)) & (Y2 != Y3))) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_r(Y4, X1) & ((Y4 = i_a) | (Y4 = i_b)) & p_r(Y5, X1) & ((Y5 = i_a) | (Y5 = i_b)) & p_r(Y6, X1) & ((Y6 = i_a) | (Y6 = i_b))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) & $true))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : ~(p_r(X7, Y8) & p_s(X7, Y8)))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj, Z23 : obj, W24 : dat] : ((named(X9) & named(Y10) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(X9, Y11) & (![Y14 : obj] : ~(p_r(Y14, Y11) & c_A(Y14))) & p_r(X9, Y12) & (![Y15 : obj] : ~(p_r(Y15, Y12) & c_A(Y15))) & p_r(X9, Y13) & (![Y16 : obj] : ~(p_r(Y16, Y13) & c_A(Y16)))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y10, Y17) & (![Y20 : obj] : ~(p_r(Y20, Y17) & c_A(Y20))) & p_r(Y10, Y18) & (![Y21 : obj] : ~(p_r(Y21, Y18) & c_A(Y21))) & p_r(Y10, Y19) & (![Y22 : obj] : ~(p_r(Y22, Y19) & c_A(Y22)))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & named(Z23) & p_s(Z23, X9) & p_s(Z23, Y10) & dp_d(X9, W24) & dp_d(Y10, W24)) => (X9 = Y10)))).
tff(ax_4, axiom, (![X25 : obj, Y26 : obj, Z27 : obj, W28 : dat] : ((named(X25) & named(Y26) & ($false & $false) & ($false & $false) & named(Z27) & p_s(X25, Z27) & p_s(Y26, Z27) & dp_d(X25, W28) & dp_d(Y26, W28)) => (X25 = Y26)))).
tff(ax_5, axiom, ~(p_s(i_a, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
