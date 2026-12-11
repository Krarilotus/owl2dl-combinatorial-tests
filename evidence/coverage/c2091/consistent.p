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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (dp_d(X1, lit_int_1) | (![V2 : dat, V3 : dat, V4 : dat] : (($false & $true & $false & $true & $false & $true) => ((V2 = V3) | (V2 = V4) | (V3 = V4)))))))).
tff(ax_2, axiom, (![X5 : obj] : ~(dp_d(X5, lit_int_1) & (![V6 : dat, V7 : dat, V8 : dat] : (($false & $true & $false & $true & $false & $true) => ((V6 = V7) | (V6 = V8) | (V7 = V8))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : ($true => (?[Y11 : obj, Y12 : obj] : (p_s(Y10, Y11) & (?[V13 : dat] : ($false & (dt_integer(V13) & dt_int_ge1(V13)))) & p_s(Y10, Y12) & (?[V14 : dat] : ($false & (dt_integer(V14) & dt_int_ge1(V14)))) & (Y11 != Y12)))))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj] : (p_r(Y16, X15) => ~(p_r(X15, Y16))))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj, Z31 : obj] : ((named(X17) & named(Y18) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_r(Y19, X17) & (![Y22 : obj] : ~(p_r(Y19, Y22) & p_r(Y22, i_b))) & p_r(Y20, X17) & (![Y23 : obj] : ~(p_r(Y20, Y23) & p_r(Y23, i_b))) & p_r(Y21, X17) & (![Y24 : obj] : ~(p_r(Y21, Y24) & p_r(Y24, i_b)))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y18) & (![Y28 : obj] : ~(p_r(Y25, Y28) & p_r(Y28, i_b))) & p_r(Y26, Y18) & (![Y29 : obj] : ~(p_r(Y26, Y29) & p_r(Y29, i_b))) & p_r(Y27, Y18) & (![Y30 : obj] : ~(p_r(Y27, Y30) & p_r(Y30, i_b)))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & named(Z31) & p_s(Z31, X17) & p_s(Z31, Y18)) => (X17 = Y18)))).
tff(ax_6, axiom, ($false | $false)).
tff(ax_7, axiom, (i_a != i_b)).
