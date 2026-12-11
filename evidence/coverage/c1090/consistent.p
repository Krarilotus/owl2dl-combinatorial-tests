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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : ($false => $true))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : ($false => ($true & dt_string(V4))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z15 : obj, W16 : dat] : ((named(X5) & named(Y6) & (?[Y7 : obj, Y8 : obj] : (p_r(X5, Y7) & (![Y9 : obj] : ~(p_s(Y9, Y7) & ((Y9 = i_a) | (Y9 = i_b)))) & p_r(X5, Y8) & (![Y10 : obj] : ~(p_s(Y10, Y8) & ((Y10 = i_a) | (Y10 = i_b)))) & (Y7 != Y8))) & (?[Y11 : obj, Y12 : obj] : (p_r(Y6, Y11) & (![Y13 : obj] : ~(p_s(Y13, Y11) & ((Y13 = i_a) | (Y13 = i_b)))) & p_r(Y6, Y12) & (![Y14 : obj] : ~(p_s(Y14, Y12) & ((Y14 = i_a) | (Y14 = i_b)))) & (Y11 != Y12))) & named(Z15) & p_r(X5, Z15) & p_r(Y6, Z15) & dp_d(X5, W16) & dp_d(Y6, W16)) => (X5 = Y6)))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj, Z31 : obj, W32 : dat] : ((named(X17) & named(Y18) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, X17) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y19) & $false & p_r(Y22, Y19) & $false) => ((Y21 = Y22)))) & p_s(Y20, X17) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, Y20) & $false & p_r(Y24, Y20) & $false) => ((Y23 = Y24))))) => ((Y19 = Y20)))) & (![Y25 : obj, Y26 : obj] : ((p_s(Y25, Y18) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y25) & $false & p_r(Y28, Y25) & $false) => ((Y27 = Y28)))) & p_s(Y26, Y18) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y26) & $false & p_r(Y30, Y26) & $false) => ((Y29 = Y30))))) => ((Y25 = Y26)))) & named(Z31) & p_r(X17, Z31) & p_r(Y18, Z31) & dp_d(X17, W32) & dp_d(Y18, W32)) => (X17 = Y18)))).
tff(ax_5, axiom, $false).
