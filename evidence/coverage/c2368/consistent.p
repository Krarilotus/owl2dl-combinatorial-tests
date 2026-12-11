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
tff(ax_1, axiom, (![X1 : obj, V2 : dat, V3 : dat] : ((dp_d(X1, V2) & dp_d(X1, V3)) => (V2 = V3)))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj, W16 : dat] : ((named(X4) & named(Y5) & ((?[Y6 : obj, Y7 : obj] : (p_s(Y6, X4) & $true & p_s(Y7, X4) & $true & (Y6 != Y7))) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(Y8, X4) & $true & p_s(Y9, X4) & $true & p_s(Y10, X4) & $true) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))) & ((?[Y11 : obj, Y12 : obj] : (p_s(Y11, Y5) & $true & p_s(Y12, Y5) & $true & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, Y5) & $true & p_s(Y14, Y5) & $true & p_s(Y15, Y5) & $true) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & dp_d(X4, W16) & dp_d(Y5, W16)) => (X4 = Y5)))).
tff(ax_3, axiom, (![X17 : obj, Y18 : obj, Z35 : obj] : ((named(X17) & named(Y18) & (?[Y19 : obj, Y20 : obj] : (p_r(Y19, X17) & ((?[V21 : dat] : ($false & ((V21 = lit_int_0) | (V21 = lit_int_1)))) & (![V22 : dat, V23 : dat] : (($false & ((V22 = lit_int_0) | (V22 = lit_int_1)) & $false & ((V23 = lit_int_0) | (V23 = lit_int_1))) => ((V22 = V23))))) & p_r(Y20, X17) & ((?[V24 : dat] : ($false & ((V24 = lit_int_0) | (V24 = lit_int_1)))) & (![V25 : dat, V26 : dat] : (($false & ((V25 = lit_int_0) | (V25 = lit_int_1)) & $false & ((V26 = lit_int_0) | (V26 = lit_int_1))) => ((V25 = V26))))) & (Y19 != Y20))) & (?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y18) & ((?[V29 : dat] : ($false & ((V29 = lit_int_0) | (V29 = lit_int_1)))) & (![V30 : dat, V31 : dat] : (($false & ((V30 = lit_int_0) | (V30 = lit_int_1)) & $false & ((V31 = lit_int_0) | (V31 = lit_int_1))) => ((V30 = V31))))) & p_r(Y28, Y18) & ((?[V32 : dat] : ($false & ((V32 = lit_int_0) | (V32 = lit_int_1)))) & (![V33 : dat, V34 : dat] : (($false & ((V33 = lit_int_0) | (V33 = lit_int_1)) & $false & ((V34 = lit_int_0) | (V34 = lit_int_1))) => ((V33 = V34))))) & (Y27 != Y28))) & named(Z35) & p_s(X17, Z35) & p_s(Y18, Z35)) => (X17 = Y18)))).
tff(ax_4, axiom, ($false & $true)).
tff(ax_5, axiom, $true).
