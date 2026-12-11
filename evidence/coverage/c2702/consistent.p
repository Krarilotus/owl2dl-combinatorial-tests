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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => ((?[Y3 : obj] : (p_r(X1, Y3) & (![Y4 : obj] : (p_r(Y3, Y4) => p_s(Y4, i_b))))) & (![Y5 : obj, Y6 : obj] : ((p_r(X1, Y5) & (![Y7 : obj] : (p_r(Y5, Y7) => p_s(Y7, i_b))) & p_r(X1, Y6) & (![Y8 : obj] : (p_r(Y6, Y8) => p_s(Y8, i_b)))) => ((Y5 = Y6)))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => (![Y11 : obj] : (p_r(Y10, Y11) => (![Y12 : obj] : (p_r(Y11, Y12) => $false))))))).
tff(ax_3, axiom, (![X13 : obj, V14 : dat] : ~(dp_d(X13, V14) & $false))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj, Z37 : obj] : ((named(X15) & named(Y16) & ((?[Y17 : obj, Y18 : obj] : (p_s(Y17, X15) & ($true & (![Y19 : obj] : ~(p_s(Y17, Y19) & p_r(i_b, Y19)))) & p_s(Y18, X15) & ($true & (![Y20 : obj] : ~(p_s(Y18, Y20) & p_r(i_b, Y20)))) & (Y17 != Y18))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, X15) & ($true & (![Y24 : obj] : ~(p_s(Y21, Y24) & p_r(i_b, Y24)))) & p_s(Y22, X15) & ($true & (![Y25 : obj] : ~(p_s(Y22, Y25) & p_r(i_b, Y25)))) & p_s(Y23, X15) & ($true & (![Y26 : obj] : ~(p_s(Y23, Y26) & p_r(i_b, Y26))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & ((?[Y27 : obj, Y28 : obj] : (p_s(Y27, Y16) & ($true & (![Y29 : obj] : ~(p_s(Y27, Y29) & p_r(i_b, Y29)))) & p_s(Y28, Y16) & ($true & (![Y30 : obj] : ~(p_s(Y28, Y30) & p_r(i_b, Y30)))) & (Y27 != Y28))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y31, Y16) & ($true & (![Y34 : obj] : ~(p_s(Y31, Y34) & p_r(i_b, Y34)))) & p_s(Y32, Y16) & ($true & (![Y35 : obj] : ~(p_s(Y32, Y35) & p_r(i_b, Y35)))) & p_s(Y33, Y16) & ($true & (![Y36 : obj] : ~(p_s(Y33, Y36) & p_r(i_b, Y36))))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & named(Z37) & $true & $true) => (X15 = Y16)))).
tff(ax_5, axiom, $false).
tff(ax_6, axiom, (i_a != i_b)).
