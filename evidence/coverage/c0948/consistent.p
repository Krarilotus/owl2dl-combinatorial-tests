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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (($true & (![V2 : dat] : ~(dp_d(X1, V2) & ((V2 = lit_int_0) | (V2 = lit_int_1))))) | ((X1 = i_a)))))).
tff(ax_2, axiom, (![X3 : obj] : ~(($true & (![V4 : dat] : ~(dp_d(X3, V4) & ((V4 = lit_int_0) | (V4 = lit_int_1))))) & ((X3 = i_a))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => $true))).
tff(ax_4, axiom, (![X7 : obj, X8 : obj, Y9 : obj] : ((p_s(X7, Y9) & p_s(X8, Y9)) => (X7 = X8)))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z24 : obj] : ((named(X10) & named(Y11) & (?[Y12 : obj] : (p_r(Y12, X10) & ((?[Y13 : obj, Y14 : obj] : (p_s(Y12, Y13) & $false & p_s(Y12, Y14) & $false & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y12, Y15) & $false & p_s(Y12, Y16) & $false & p_s(Y12, Y17) & $false) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))))) & (?[Y18 : obj] : (p_r(Y18, Y11) & ((?[Y19 : obj, Y20 : obj] : (p_s(Y18, Y19) & $false & p_s(Y18, Y20) & $false & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y18, Y21) & $false & p_s(Y18, Y22) & $false & p_s(Y18, Y23) & $false) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))))) & named(Z24) & p_s(Z24, X10) & p_s(Z24, Y11)) => (X10 = Y11)))).
tff(ax_6, axiom, (![X25 : obj, Y26 : obj, Z35 : obj] : ((named(X25) & named(Y26) & (?[Y27 : obj, Y28 : obj] : (p_s(Y27, X25) & (![V29 : dat] : (dp_d(Y27, V29) => dt_integer(V29))) & p_s(Y28, X25) & (![V30 : dat] : (dp_d(Y28, V30) => dt_integer(V30))) & (Y27 != Y28))) & (?[Y31 : obj, Y32 : obj] : (p_s(Y31, Y26) & (![V33 : dat] : (dp_d(Y31, V33) => dt_integer(V33))) & p_s(Y32, Y26) & (![V34 : dat] : (dp_d(Y32, V34) => dt_integer(V34))) & (Y31 != Y32))) & named(Z35) & p_r(Z35, X25) & p_r(Z35, Y26)) => (X25 = Y26)))).
tff(ax_7, axiom, $false).
