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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => ((?[Y5 : obj, Y6 : obj] : (p_s(Y4, Y5) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, Y5) & p_r(Y7, Y7) & p_s(Y8, Y5) & p_r(Y8, Y8)) => ((Y7 = Y8)))) & p_s(Y4, Y6) & (![Y9 : obj, Y10 : obj] : ((p_s(Y9, Y6) & p_r(Y9, Y9) & p_s(Y10, Y6) & p_r(Y10, Y10)) => ((Y9 = Y10)))) & (Y5 != Y6))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y4, Y11) & (![Y14 : obj, Y15 : obj] : ((p_s(Y14, Y11) & p_r(Y14, Y14) & p_s(Y15, Y11) & p_r(Y15, Y15)) => ((Y14 = Y15)))) & p_s(Y4, Y12) & (![Y16 : obj, Y17 : obj] : ((p_s(Y16, Y12) & p_r(Y16, Y16) & p_s(Y17, Y12) & p_r(Y17, Y17)) => ((Y16 = Y17)))) & p_s(Y4, Y13) & (![Y18 : obj, Y19 : obj] : ((p_s(Y18, Y13) & p_r(Y18, Y18) & p_s(Y19, Y13) & p_r(Y19, Y19)) => ((Y18 = Y19))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
tff(ax_3, axiom, (![X20 : obj, V21 : dat] : ~(dp_d(X20, V21) & $false))).
tff(ax_4, axiom, (![X22 : obj, Y23 : obj, Z44 : obj, W45 : dat] : ((named(X22) & named(Y23) & ((?[Y24 : obj, Y25 : obj] : (p_s(Y24, X22) & (?[V26 : dat] : ($false & $true)) & p_s(Y25, X22) & (?[V27 : dat] : ($false & $true)) & (Y24 != Y25))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, X22) & (?[V31 : dat] : ($false & $true)) & p_s(Y29, X22) & (?[V32 : dat] : ($false & $true)) & p_s(Y30, X22) & (?[V33 : dat] : ($false & $true))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & ((?[Y34 : obj, Y35 : obj] : (p_s(Y34, Y23) & (?[V36 : dat] : ($false & $true)) & p_s(Y35, Y23) & (?[V37 : dat] : ($false & $true)) & (Y34 != Y35))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(Y38, Y23) & (?[V41 : dat] : ($false & $true)) & p_s(Y39, Y23) & (?[V42 : dat] : ($false & $true)) & p_s(Y40, Y23) & (?[V43 : dat] : ($false & $true))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & named(Z44) & p_r(Z44, X22) & p_r(Z44, Y23) & dp_d(X22, W45) & dp_d(Y23, W45)) => (X22 = Y23)))).
tff(ax_5, axiom, (![X46 : obj, Y47 : obj, Z48 : obj, W49 : dat] : ((named(X46) & named(Y47) & (dp_d(X46, lit_int_0) | ((X46 = i_b))) & (dp_d(Y47, lit_int_0) | ((Y47 = i_b))) & named(Z48) & p_r(X46, Z48) & p_r(Y47, Z48) & dp_d(X46, W49) & dp_d(Y47, W49)) => (X46 = Y47)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
