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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (?[Y3 : obj] : (p_s(Y3, Y2) & $true))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) => ~(p_s(Y5, X4))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z32 : obj, W33 : dat] : ((named(X6) & named(Y7) & (![Y8 : obj, Y9 : obj] : ((p_s(X6, Y8) & ((?[Y10 : obj, Y11 : obj] : (p_s(Y10, Y8) & p_s(i_a, Y10) & p_s(Y11, Y8) & p_s(i_a, Y11) & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y8) & p_s(i_a, Y12) & p_s(Y13, Y8) & p_s(i_a, Y13) & p_s(Y14, Y8) & p_s(i_a, Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & p_s(X6, Y9) & ((?[Y15 : obj, Y16 : obj] : (p_s(Y15, Y9) & p_s(i_a, Y15) & p_s(Y16, Y9) & p_s(i_a, Y16) & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y17, Y9) & p_s(i_a, Y17) & p_s(Y18, Y9) & p_s(i_a, Y18) & p_s(Y19, Y9) & p_s(i_a, Y19)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))) => ((Y8 = Y9)))) & (![Y20 : obj, Y21 : obj] : ((p_s(Y7, Y20) & ((?[Y22 : obj, Y23 : obj] : (p_s(Y22, Y20) & p_s(i_a, Y22) & p_s(Y23, Y20) & p_s(i_a, Y23) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, Y20) & p_s(i_a, Y24) & p_s(Y25, Y20) & p_s(i_a, Y25) & p_s(Y26, Y20) & p_s(i_a, Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) & p_s(Y7, Y21) & ((?[Y27 : obj, Y28 : obj] : (p_s(Y27, Y21) & p_s(i_a, Y27) & p_s(Y28, Y21) & p_s(i_a, Y28) & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y29, Y21) & p_s(i_a, Y29) & p_s(Y30, Y21) & p_s(i_a, Y30) & p_s(Y31, Y21) & p_s(i_a, Y31)) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))))) => ((Y20 = Y21)))) & named(Z32) & p_r(Z32, X6) & p_r(Z32, Y7) & dp_d(X6, W33) & dp_d(Y7, W33)) => (X6 = Y7)))).
tff(ax_4, axiom, (?[Y34 : obj, Y35 : obj] : (p_s(Y34, i_a) & (![Y36 : obj, Y37 : obj] : ((p_r(Y34, Y36) & p_s(Y36, i_a) & p_r(Y34, Y37) & p_s(Y37, i_a)) => ((Y36 = Y37)))) & p_s(Y35, i_a) & (![Y38 : obj, Y39 : obj] : ((p_r(Y35, Y38) & p_s(Y38, i_a) & p_r(Y35, Y39) & p_s(Y39, i_a)) => ((Y38 = Y39)))) & (Y34 != Y35)))).
tff(ax_5, axiom, (i_a = i_b)).
tff(ax_6, axiom, (i_a != i_b)).
