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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj, Y4 : obj] : ((p_s(Y3, X1) & (![V5 : dat] : ($false => dt_string(V5))) & p_s(Y4, X1) & (![V6 : dat] : ($false => dt_string(V6)))) => ((Y3 = Y4))))))).
tff(ax_2, axiom, (![X7 : obj, V8 : dat] : ~(dp_d(X7, V8) & $false))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj, Z15 : obj] : ((named(X9) & named(Y10) & (![Y11 : obj] : ~(p_s(Y11, X9) & (![Y12 : obj] : (p_r(Y11, Y12) => p_r(Y12, i_a))))) & (![Y13 : obj] : ~(p_s(Y13, Y10) & (![Y14 : obj] : (p_r(Y13, Y14) => p_r(Y14, i_a))))) & named(Z15) & p_r(X9, Z15) & p_r(Y10, Z15)) => (X9 = Y10)))).
tff(ax_4, axiom, (![X16 : obj, Y17 : obj, Z38 : obj] : ((named(X16) & named(Y17) & ((?[Y18 : obj, Y19 : obj] : (p_s(X16, Y18) & (![Y20 : obj] : (p_s(Y20, Y18) => p_r(i_a, Y20))) & p_s(X16, Y19) & (![Y21 : obj] : (p_s(Y21, Y19) => p_r(i_a, Y21))) & (Y18 != Y19))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(X16, Y22) & (![Y25 : obj] : (p_s(Y25, Y22) => p_r(i_a, Y25))) & p_s(X16, Y23) & (![Y26 : obj] : (p_s(Y26, Y23) => p_r(i_a, Y26))) & p_s(X16, Y24) & (![Y27 : obj] : (p_s(Y27, Y24) => p_r(i_a, Y27)))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y17, Y28) & (![Y30 : obj] : (p_s(Y30, Y28) => p_r(i_a, Y30))) & p_s(Y17, Y29) & (![Y31 : obj] : (p_s(Y31, Y29) => p_r(i_a, Y31))) & (Y28 != Y29))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y17, Y32) & (![Y35 : obj] : (p_s(Y35, Y32) => p_r(i_a, Y35))) & p_s(Y17, Y33) & (![Y36 : obj] : (p_s(Y36, Y33) => p_r(i_a, Y36))) & p_s(Y17, Y34) & (![Y37 : obj] : (p_s(Y37, Y34) => p_r(i_a, Y37)))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) & named(Z38) & $true & $true) => (X16 = Y17)))).
tff(ax_5, axiom, (![X39 : obj, Y40 : obj, Z41 : obj, W42 : dat] : ((named(X39) & named(Y40) & (p_r(i_b, X39) & $false) & (p_r(i_b, Y40) & $false) & named(Z41) & p_r(Z41, X39) & p_r(Z41, Y40) & dp_d(X39, W42) & dp_d(Y40, W42)) => (X39 = Y40)))).
tff(ax_6, axiom, $false).
