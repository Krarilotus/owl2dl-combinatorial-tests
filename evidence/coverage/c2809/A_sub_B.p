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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ~(p_r(X3, Y4) & p_r(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => ~(p_s(X5, Y6))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z29 : obj] : ((named(X7) & named(Y8) & ((?[Y9 : obj, Y10 : obj] : (p_s(Y9, X7) & ($true & (![Y11 : obj] : ~(p_r(Y9, Y11) & p_r(i_b, Y11)))) & p_s(Y10, X7) & ($true & (![Y12 : obj] : ~(p_r(Y10, Y12) & p_r(i_b, Y12)))) & (Y9 != Y10))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, X7) & ($true & (![Y16 : obj] : ~(p_r(Y13, Y16) & p_r(i_b, Y16)))) & p_s(Y14, X7) & ($true & (![Y17 : obj] : ~(p_r(Y14, Y17) & p_r(i_b, Y17)))) & p_s(Y15, X7) & ($true & (![Y18 : obj] : ~(p_r(Y15, Y18) & p_r(i_b, Y18))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & ((?[Y19 : obj, Y20 : obj] : (p_s(Y19, Y8) & ($true & (![Y21 : obj] : ~(p_r(Y19, Y21) & p_r(i_b, Y21)))) & p_s(Y20, Y8) & ($true & (![Y22 : obj] : ~(p_r(Y20, Y22) & p_r(i_b, Y22)))) & (Y19 != Y20))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y8) & ($true & (![Y26 : obj] : ~(p_r(Y23, Y26) & p_r(i_b, Y26)))) & p_s(Y24, Y8) & ($true & (![Y27 : obj] : ~(p_r(Y24, Y27) & p_r(i_b, Y27)))) & p_s(Y25, Y8) & ($true & (![Y28 : obj] : ~(p_r(Y25, Y28) & p_r(i_b, Y28))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & named(Z29) & $true & $true) => (X7 = Y8)))).
tff(ax_5, axiom, (![X30 : obj, Y31 : obj, W44 : dat] : ((named(X30) & named(Y31) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(X30, Y32) & (![Y35 : obj] : ~(p_s(Y32, Y35) & $true)) & p_r(X30, Y33) & (![Y36 : obj] : ~(p_s(Y33, Y36) & $true)) & p_r(X30, Y34) & (![Y37 : obj] : ~(p_s(Y34, Y37) & $true))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y31, Y38) & (![Y41 : obj] : ~(p_s(Y38, Y41) & $true)) & p_r(Y31, Y39) & (![Y42 : obj] : ~(p_s(Y39, Y42) & $true)) & p_r(Y31, Y40) & (![Y43 : obj] : ~(p_s(Y40, Y43) & $true))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40)))) & dp_d(X30, W44) & dp_d(Y31, W44)) => (X30 = Y31)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
