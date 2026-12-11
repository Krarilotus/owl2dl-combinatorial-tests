% Question: A_sub_B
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
tff(ax_1, axiom, (![X1 : obj] : ~($false & (![Y2 : obj, Y3 : obj] : ((p_r(Y2, X1) & p_s(i_b, Y2) & p_r(Y3, X1) & p_s(i_b, Y3)) => ((Y2 = Y3))))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_r(X4, Y5) <=> p_r(X4, Y5)))).
tff(ax_3, axiom, (![X6 : obj] : ~(p_s(X6, X6)))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat] : (dp_d(X7, V8) => ((?[Y9 : obj, Y10 : obj] : (p_r(X7, Y9) & ((?[Y11 : obj] : (p_s(Y9, Y11) & p_r(Y11, Y11))) & (![Y12 : obj, Y13 : obj] : ((p_s(Y9, Y12) & p_r(Y12, Y12) & p_s(Y9, Y13) & p_r(Y13, Y13)) => ((Y12 = Y13))))) & p_r(X7, Y10) & ((?[Y14 : obj] : (p_s(Y10, Y14) & p_r(Y14, Y14))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y10, Y15) & p_r(Y15, Y15) & p_s(Y10, Y16) & p_r(Y16, Y16)) => ((Y15 = Y16))))) & (Y9 != Y10))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(X7, Y17) & ((?[Y20 : obj] : (p_s(Y17, Y20) & p_r(Y20, Y20))) & (![Y21 : obj, Y22 : obj] : ((p_s(Y17, Y21) & p_r(Y21, Y21) & p_s(Y17, Y22) & p_r(Y22, Y22)) => ((Y21 = Y22))))) & p_r(X7, Y18) & ((?[Y23 : obj] : (p_s(Y18, Y23) & p_r(Y23, Y23))) & (![Y24 : obj, Y25 : obj] : ((p_s(Y18, Y24) & p_r(Y24, Y24) & p_s(Y18, Y25) & p_r(Y25, Y25)) => ((Y24 = Y25))))) & p_r(X7, Y19) & ((?[Y26 : obj] : (p_s(Y19, Y26) & p_r(Y26, Y26))) & (![Y27 : obj, Y28 : obj] : ((p_s(Y19, Y27) & p_r(Y27, Y27) & p_s(Y19, Y28) & p_r(Y28, Y28)) => ((Y27 = Y28)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
tff(ax_5, axiom, (![X29 : obj, Y30 : obj, Z31 : obj, W32 : dat] : ((named(X29) & named(Y30) & $true & $true & named(Z31) & p_r(X29, Z31) & p_r(Y30, Z31) & dp_d(X29, W32) & dp_d(Y30, W32)) => (X29 = Y30)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
