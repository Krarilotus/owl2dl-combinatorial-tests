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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) <=> $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (?[Y5 : obj] : (p_r(Y4, Y5) & (?[Y6 : obj] : (p_s(Y6, Y5) & $false))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($false => (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y8, Y9) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y9) & p_s(i_b, Y12) & p_r(Y13, Y9) & p_s(i_b, Y13) & p_r(Y14, Y9) & p_s(i_b, Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & p_r(Y8, Y10) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, Y10) & p_s(i_b, Y15) & p_r(Y16, Y10) & p_s(i_b, Y16) & p_r(Y17, Y10) & p_s(i_b, Y17)) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & p_r(Y8, Y11) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y11) & p_s(i_b, Y18) & p_r(Y19, Y11) & p_s(i_b, Y19) & p_r(Y20, Y11) & p_s(i_b, Y20)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))))).
tff(ax_4, axiom, (![X21 : obj] : p_s(X21, X21))).
tff(ax_5, axiom, (![X22 : obj, V23 : dat] : (dp_d(X22, V23) <=> $false))).
tff(ax_6, axiom, (![X24 : obj, Y25 : obj, Z46 : obj, W47 : dat] : ((named(X24) & named(Y25) & ((?[Y26 : obj, Y27 : obj] : (p_r(X24, Y26) & (![V28 : dat] : ($false => $true)) & p_r(X24, Y27) & (![V29 : dat] : ($false => $true)) & (Y26 != Y27))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(X24, Y30) & (![V33 : dat] : ($false => $true)) & p_r(X24, Y31) & (![V34 : dat] : ($false => $true)) & p_r(X24, Y32) & (![V35 : dat] : ($false => $true))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y25, Y36) & (![V38 : dat] : ($false => $true)) & p_r(Y25, Y37) & (![V39 : dat] : ($false => $true)) & (Y36 != Y37))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y25, Y40) & (![V43 : dat] : ($false => $true)) & p_r(Y25, Y41) & (![V44 : dat] : ($false => $true)) & p_r(Y25, Y42) & (![V45 : dat] : ($false => $true))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & named(Z46) & $true & $true & dp_d(X24, W47) & dp_d(Y25, W47)) => (X24 = Y25)))).
