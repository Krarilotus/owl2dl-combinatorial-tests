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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (((?[Y2 : obj, Y3 : obj] : (p_r(X1, Y2) & $true & p_r(X1, Y3) & $true & (Y2 != Y3))) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_r(X1, Y4) & $true & p_r(X1, Y5) & $true & p_r(X1, Y6) & $true) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) | p_r(X1, X1))))).
tff(ax_2, axiom, (![X7 : obj] : ~(((?[Y8 : obj, Y9 : obj] : (p_r(X7, Y8) & $true & p_r(X7, Y9) & $true & (Y8 != Y9))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(X7, Y10) & $true & p_r(X7, Y11) & $true & p_r(X7, Y12) & $true) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & p_r(X7, X7)))).
tff(ax_3, axiom, (![X13 : obj] : (c_B(X13) <=> (($true & (![V14 : dat] : ~($false & (dt_integer(V14) & dt_int_ge1(V14))))) | $true)))).
tff(ax_4, axiom, (![X15 : obj] : ~(($true & (![V16 : dat] : ~($false & (dt_integer(V16) & dt_int_ge1(V16))))) & $true))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj] : (p_s(X17, Y18) => (dp_d(Y18, lit_int_1) | $true)))).
tff(ax_6, axiom, (![X19 : obj, Y20 : obj, Z29 : obj, W30 : dat] : ((named(X19) & named(Y20) & (?[Y21 : obj, Y22 : obj] : (p_s(Y21, X19) & (![Y23 : obj] : ~(p_r(Y23, Y21) & dp_d(Y23, lit_int_0))) & p_s(Y22, X19) & (![Y24 : obj] : ~(p_r(Y24, Y22) & dp_d(Y24, lit_int_0))) & (Y21 != Y22))) & (?[Y25 : obj, Y26 : obj] : (p_s(Y25, Y20) & (![Y27 : obj] : ~(p_r(Y27, Y25) & dp_d(Y27, lit_int_0))) & p_s(Y26, Y20) & (![Y28 : obj] : ~(p_r(Y28, Y26) & dp_d(Y28, lit_int_0))) & (Y25 != Y26))) & named(Z29) & $true & $true & dp_d(X19, W30) & dp_d(Y20, W30)) => (X19 = Y20)))).
tff(ax_7, axiom, (?[Y31 : obj] : (p_s(Y31, i_b) & (?[Y32 : obj] : (p_s(Y32, Y31) & ((Y32 = i_a))))))).
tff(ax_8, axiom, (i_a = i_b)).
