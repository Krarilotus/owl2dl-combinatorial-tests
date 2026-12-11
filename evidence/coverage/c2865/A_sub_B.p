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
tff(ax_1, axiom, (![X1 : obj] : (((?[Y2 : obj] : (p_r(X1, Y2) & c_A(Y2))) & (![Y3 : obj, Y4 : obj] : ((p_r(X1, Y3) & c_A(Y3) & p_r(X1, Y4) & c_A(Y4)) => ((Y3 = Y4))))) => $true))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => $true))).
tff(ax_3, axiom, (![X7 : obj] : p_s(X7, X7))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, W30 : dat] : ((named(X8) & named(Y9) & ((?[Y10 : obj, Y11 : obj] : (p_r(Y10, X8) & (?[Y12 : obj] : (p_s(Y12, Y10) & $false)) & p_r(Y11, X8) & (?[Y13 : obj] : (p_s(Y13, Y11) & $false)) & (Y10 != Y11))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y14, X8) & (?[Y17 : obj] : (p_s(Y17, Y14) & $false)) & p_r(Y15, X8) & (?[Y18 : obj] : (p_s(Y18, Y15) & $false)) & p_r(Y16, X8) & (?[Y19 : obj] : (p_s(Y19, Y16) & $false))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & ((?[Y20 : obj, Y21 : obj] : (p_r(Y20, Y9) & (?[Y22 : obj] : (p_s(Y22, Y20) & $false)) & p_r(Y21, Y9) & (?[Y23 : obj] : (p_s(Y23, Y21) & $false)) & (Y20 != Y21))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y9) & (?[Y27 : obj] : (p_s(Y27, Y24) & $false)) & p_r(Y25, Y9) & (?[Y28 : obj] : (p_s(Y28, Y25) & $false)) & p_r(Y26, Y9) & (?[Y29 : obj] : (p_s(Y29, Y26) & $false))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) & dp_d(X8, W30) & dp_d(Y9, W30)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z35 : obj, W36 : dat] : ((named(X31) & named(Y32) & (?[V33 : dat] : ($false & (~(dt_string(V33))))) & (?[V34 : dat] : ($false & (~(dt_string(V34))))) & named(Z35) & p_s(Z35, X31) & p_s(Z35, Y32) & dp_d(X31, W36) & dp_d(Y32, W36)) => (X31 = Y32)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
