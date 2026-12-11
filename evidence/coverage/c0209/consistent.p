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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ($true & (![Y3 : obj] : ~(p_s(Y3, X1) & (![V4 : dat, V5 : dat] : (($false & dt_string(V4) & $false & dt_string(V5)) => ((V4 = V5)))))))))).
tff(ax_2, axiom, (![X6 : obj, Y7 : obj, Z20 : obj] : ((named(X6) & named(Y7) & (![Y8 : obj] : (p_r(Y8, X6) => ((?[Y9 : obj, Y10 : obj] : (p_r(Y9, Y8) & $false & p_r(Y10, Y8) & $false & (Y9 != Y10))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y11, Y8) & $false & p_r(Y12, Y8) & $false & p_r(Y13, Y8) & $false) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))) & (![Y14 : obj] : (p_r(Y14, Y7) => ((?[Y15 : obj, Y16 : obj] : (p_r(Y15, Y14) & $false & p_r(Y16, Y14) & $false & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y14) & $false & p_r(Y18, Y14) & $false & p_r(Y19, Y14) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))))) & named(Z20) & $true & $true) => (X6 = Y7)))).
tff(ax_3, axiom, (![X21 : obj, Y22 : obj, Z35 : obj, W36 : dat] : ((named(X21) & named(Y22) & (?[Y23 : obj, Y24 : obj] : (p_r(Y23, X21) & (?[Y25 : obj, Y26 : obj] : (p_r(Y25, Y23) & $false & p_r(Y26, Y23) & $false & (Y25 != Y26))) & p_r(Y24, X21) & (?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y24) & $false & p_r(Y28, Y24) & $false & (Y27 != Y28))) & (Y23 != Y24))) & (?[Y29 : obj, Y30 : obj] : (p_r(Y29, Y22) & (?[Y31 : obj, Y32 : obj] : (p_r(Y31, Y29) & $false & p_r(Y32, Y29) & $false & (Y31 != Y32))) & p_r(Y30, Y22) & (?[Y33 : obj, Y34 : obj] : (p_r(Y33, Y30) & $false & p_r(Y34, Y30) & $false & (Y33 != Y34))) & (Y29 != Y30))) & named(Z35) & p_s(X21, Z35) & p_s(Y22, Z35) & dp_d(X21, W36) & dp_d(Y22, W36)) => (X21 = Y22)))).
tff(ax_4, axiom, ~(p_r(i_b, i_a))).
tff(ax_5, axiom, $false).
tff(ax_6, axiom, ~(dp_d(i_b, lit_int_1))).
