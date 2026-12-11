% Question: consistency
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
tff(named_def, axiom, ![X : obj] : (named(X) <=> ((X = i_a) | (X = i_b)))).
tff(ax_1, axiom, (![X1 : obj] : (p_s(X1, i_b) <=> (![Y2 : obj, Y3 : obj] : ((p_r(X1, Y2) & p_r(i_b, Y2) & p_r(X1, Y3) & p_r(i_b, Y3)) => ((Y2 = Y3))))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($false => (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y6, Y5) & ((?[Y9 : obj, Y10 : obj] : (p_r(Y6, Y9) & p_s(Y9, i_a) & p_r(Y6, Y10) & p_s(Y10, i_a) & (Y9 != Y10))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y6, Y11) & p_s(Y11, i_a) & p_r(Y6, Y12) & p_s(Y12, i_a) & p_r(Y6, Y13) & p_s(Y13, i_a)) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))) & p_s(Y7, Y5) & ((?[Y14 : obj, Y15 : obj] : (p_r(Y7, Y14) & p_s(Y14, i_a) & p_r(Y7, Y15) & p_s(Y15, i_a) & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y7, Y16) & p_s(Y16, i_a) & p_r(Y7, Y17) & p_s(Y17, i_a) & p_r(Y7, Y18) & p_s(Y18, i_a)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) & p_s(Y8, Y5) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y8, Y19) & p_s(Y19, i_a) & p_r(Y8, Y20) & p_s(Y20, i_a) & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y8, Y21) & p_s(Y21, i_a) & p_r(Y8, Y22) & p_s(Y22, i_a) & p_r(Y8, Y23) & p_s(Y23, i_a)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))).
tff(ax_3, axiom, (![X24 : obj, V25 : dat] : (dp_d(X24, V25) <=> $false))).
tff(ax_4, axiom, (![V26 : dat] : (dt_def_dt(V26) <=> (((V26 = lit_int_0)) | dt_integer(V26))))).
tff(ax_5, axiom, (![X27 : obj, Y28 : obj, Z35 : obj] : ((named(X27) & named(Y28) & (?[Y29 : obj] : (p_s(Y29, X27) & (![Y30 : obj, Y31 : obj] : ((p_s(Y29, Y30) & p_s(Y30, i_b) & p_s(Y29, Y31) & p_s(Y31, i_b)) => ((Y30 = Y31)))))) & (?[Y32 : obj] : (p_s(Y32, Y28) & (![Y33 : obj, Y34 : obj] : ((p_s(Y32, Y33) & p_s(Y33, i_b) & p_s(Y32, Y34) & p_s(Y34, i_b)) => ((Y33 = Y34)))))) & named(Z35) & $true & $true) => (X27 = Y28)))).
tff(ax_6, axiom, $false).
