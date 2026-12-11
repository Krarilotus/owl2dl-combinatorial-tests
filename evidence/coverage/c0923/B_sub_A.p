% Question: B_sub_A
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
tff(ax_1, axiom, (![X1 : obj] : (p_r(i_a, X1) => (![Y2 : obj] : (p_s(X1, Y2) => p_s(Y2, Y2)))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => p_r(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) => $true))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z29 : obj, W30 : dat] : ((named(X7) & named(Y8) & ((?[Y9 : obj, Y10 : obj] : (p_s(Y9, X7) & (?[Y11 : obj] : ($false & ((Y11 = i_a)))) & p_s(Y10, X7) & (?[Y12 : obj] : ($false & ((Y12 = i_a)))) & (Y9 != Y10))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, X7) & (?[Y16 : obj] : ($false & ((Y16 = i_a)))) & p_s(Y14, X7) & (?[Y17 : obj] : ($false & ((Y17 = i_a)))) & p_s(Y15, X7) & (?[Y18 : obj] : ($false & ((Y18 = i_a))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & ((?[Y19 : obj, Y20 : obj] : (p_s(Y19, Y8) & (?[Y21 : obj] : ($false & ((Y21 = i_a)))) & p_s(Y20, Y8) & (?[Y22 : obj] : ($false & ((Y22 = i_a)))) & (Y19 != Y20))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y8) & (?[Y26 : obj] : ($false & ((Y26 = i_a)))) & p_s(Y24, Y8) & (?[Y27 : obj] : ($false & ((Y27 = i_a)))) & p_s(Y25, Y8) & (?[Y28 : obj] : ($false & ((Y28 = i_a))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & named(Z29) & $true & $true & dp_d(X7, W30) & dp_d(Y8, W30)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z45 : obj] : ((named(X31) & named(Y32) & ((?[Y33 : obj] : (p_s(Y33, X31) & (![Y34 : obj] : (p_r(Y34, Y33) => p_s(Y34, i_b))))) & (![Y35 : obj, Y36 : obj] : ((p_s(Y35, X31) & (![Y37 : obj] : (p_r(Y37, Y35) => p_s(Y37, i_b))) & p_s(Y36, X31) & (![Y38 : obj] : (p_r(Y38, Y36) => p_s(Y38, i_b)))) => ((Y35 = Y36))))) & ((?[Y39 : obj] : (p_s(Y39, Y32) & (![Y40 : obj] : (p_r(Y40, Y39) => p_s(Y40, i_b))))) & (![Y41 : obj, Y42 : obj] : ((p_s(Y41, Y32) & (![Y43 : obj] : (p_r(Y43, Y41) => p_s(Y43, i_b))) & p_s(Y42, Y32) & (![Y44 : obj] : (p_r(Y44, Y42) => p_s(Y44, i_b)))) => ((Y41 = Y42))))) & named(Z45) & p_r(X31, Z45) & p_r(Y32, Z45)) => (X31 = Y32)))).
tff(ax_6, axiom, p_r(i_b, i_a)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
