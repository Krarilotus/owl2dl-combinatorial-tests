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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : (($true & p_s(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_r(X4, Y5) <=> p_s(Y5, X4)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_r(X6, Y7) => (![Y8 : obj] : ~(p_s(X6, Y8) & (![Y9 : obj] : (p_r(Y9, Y8) => p_s(Y9, Y9)))))))).
tff(ax_4, axiom, (![X10 : obj, V11 : dat] : ($false => (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, X10) & ((?[Y15 : obj] : (p_r(Y12, Y15) & $false)) & (![Y16 : obj, Y17 : obj] : ((p_r(Y12, Y16) & $false & p_r(Y12, Y17) & $false) => ((Y16 = Y17))))) & p_s(Y13, X10) & ((?[Y18 : obj] : (p_r(Y13, Y18) & $false)) & (![Y19 : obj, Y20 : obj] : ((p_r(Y13, Y19) & $false & p_r(Y13, Y20) & $false) => ((Y19 = Y20))))) & p_s(Y14, X10) & ((?[Y21 : obj] : (p_r(Y14, Y21) & $false)) & (![Y22 : obj, Y23 : obj] : ((p_r(Y14, Y22) & $false & p_r(Y14, Y23) & $false) => ((Y22 = Y23)))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj, Z46 : obj, W47 : dat] : ((named(X24) & named(Y25) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y26, X24) & (![Y28 : obj] : ~(p_s(Y28, Y26) & ((Y28 = i_a)))) & p_r(Y27, X24) & (![Y29 : obj] : ~(p_s(Y29, Y27) & ((Y29 = i_a)))) & (Y26 != Y27))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, X24) & (![Y33 : obj] : ~(p_s(Y33, Y30) & ((Y33 = i_a)))) & p_r(Y31, X24) & (![Y34 : obj] : ~(p_s(Y34, Y31) & ((Y34 = i_a)))) & p_r(Y32, X24) & (![Y35 : obj] : ~(p_s(Y35, Y32) & ((Y35 = i_a))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y36, Y25) & (![Y38 : obj] : ~(p_s(Y38, Y36) & ((Y38 = i_a)))) & p_r(Y37, Y25) & (![Y39 : obj] : ~(p_s(Y39, Y37) & ((Y39 = i_a)))) & (Y36 != Y37))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y40, Y25) & (![Y43 : obj] : ~(p_s(Y43, Y40) & ((Y43 = i_a)))) & p_r(Y41, Y25) & (![Y44 : obj] : ~(p_s(Y44, Y41) & ((Y44 = i_a)))) & p_r(Y42, Y25) & (![Y45 : obj] : ~(p_s(Y45, Y42) & ((Y45 = i_a))))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & named(Z46) & p_r(X24, Z46) & p_r(Y25, Z46) & dp_d(X24, W47) & dp_d(Y25, W47)) => (X24 = Y25)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
