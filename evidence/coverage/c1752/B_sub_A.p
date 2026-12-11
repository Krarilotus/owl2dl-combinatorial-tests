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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : (dp_d(X1, V2) => $true))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : ~(dp_d(X3, V4) & $false))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z31 : obj, W32 : dat] : ((named(X5) & named(Y6) & (?[Y7 : obj, Y8 : obj] : (p_r(X5, Y7) & ((?[Y9 : obj, Y10 : obj] : (p_s(Y9, Y7) & p_s(Y9, Y9) & p_s(Y10, Y7) & p_s(Y10, Y10) & (Y9 != Y10))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y11, Y7) & p_s(Y11, Y11) & p_s(Y12, Y7) & p_s(Y12, Y12) & p_s(Y13, Y7) & p_s(Y13, Y13)) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))) & p_r(X5, Y8) & ((?[Y14 : obj, Y15 : obj] : (p_s(Y14, Y8) & p_s(Y14, Y14) & p_s(Y15, Y8) & p_s(Y15, Y15) & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, Y8) & p_s(Y16, Y16) & p_s(Y17, Y8) & p_s(Y17, Y17) & p_s(Y18, Y8) & p_s(Y18, Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) & (Y7 != Y8))) & (?[Y19 : obj, Y20 : obj] : (p_r(Y6, Y19) & ((?[Y21 : obj, Y22 : obj] : (p_s(Y21, Y19) & p_s(Y21, Y21) & p_s(Y22, Y19) & p_s(Y22, Y22) & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y19) & p_s(Y23, Y23) & p_s(Y24, Y19) & p_s(Y24, Y24) & p_s(Y25, Y19) & p_s(Y25, Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & p_r(Y6, Y20) & ((?[Y26 : obj, Y27 : obj] : (p_s(Y26, Y20) & p_s(Y26, Y26) & p_s(Y27, Y20) & p_s(Y27, Y27) & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y20) & p_s(Y28, Y28) & p_s(Y29, Y20) & p_s(Y29, Y29) & p_s(Y30, Y20) & p_s(Y30, Y30)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & (Y19 != Y20))) & named(Z31) & $true & $true & dp_d(X5, W32) & dp_d(Y6, W32)) => (X5 = Y6)))).
tff(ax_4, axiom, ~(dp_d(i_a, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
