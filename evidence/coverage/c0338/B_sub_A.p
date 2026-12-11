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
tff(ax_1, axiom, (![X1 : obj] : ~((![V2 : dat] : (dp_d(X1, V2) => ((V2 = lit_int_0) | (V2 = lit_int_1)))) & $false))).
tff(ax_2, axiom, (![X3 : obj] : p_s(X3, X3))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj, Z12 : obj] : ((named(X4) & named(Y5) & (![Y6 : obj] : ~(p_s(X4, Y6) & (?[Y7 : obj, Y8 : obj] : (p_s(Y7, Y6) & $false & p_s(Y8, Y6) & $false & (Y7 != Y8))))) & (![Y9 : obj] : ~(p_s(Y5, Y9) & (?[Y10 : obj, Y11 : obj] : (p_s(Y10, Y9) & $false & p_s(Y11, Y9) & $false & (Y10 != Y11))))) & named(Z12) & $true & $true) => (X4 = Y5)))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj, Z35 : obj] : ((named(X13) & named(Y14) & ((?[Y15 : obj, Y16 : obj] : (p_r(X13, Y15) & (![V17 : dat] : (dp_d(Y15, V17) => dt_string(V17))) & p_r(X13, Y16) & (![V18 : dat] : (dp_d(Y16, V18) => dt_string(V18))) & (Y15 != Y16))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_r(X13, Y19) & (![V22 : dat] : (dp_d(Y19, V22) => dt_string(V22))) & p_r(X13, Y20) & (![V23 : dat] : (dp_d(Y20, V23) => dt_string(V23))) & p_r(X13, Y21) & (![V24 : dat] : (dp_d(Y21, V24) => dt_string(V24)))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) & ((?[Y25 : obj, Y26 : obj] : (p_r(Y14, Y25) & (![V27 : dat] : (dp_d(Y25, V27) => dt_string(V27))) & p_r(Y14, Y26) & (![V28 : dat] : (dp_d(Y26, V28) => dt_string(V28))) & (Y25 != Y26))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y14, Y29) & (![V32 : dat] : (dp_d(Y29, V32) => dt_string(V32))) & p_r(Y14, Y30) & (![V33 : dat] : (dp_d(Y30, V33) => dt_string(V33))) & p_r(Y14, Y31) & (![V34 : dat] : (dp_d(Y31, V34) => dt_string(V34)))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) & named(Z35) & p_s(Z35, X13) & p_s(Z35, Y14)) => (X13 = Y14)))).
tff(ax_5, axiom, (![X36 : obj, Y37 : obj, Z40 : obj] : ((named(X36) & named(Y37) & (![Y38 : obj] : (p_r(Y38, X36) => $true)) & (![Y39 : obj] : (p_r(Y39, Y37) => $true)) & named(Z40) & p_s(X36, Z40) & p_s(Y37, Z40)) => (X36 = Y37)))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
