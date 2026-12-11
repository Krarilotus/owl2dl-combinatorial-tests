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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (?[Y3 : obj] : (p_s(X1, Y3) & $true))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => (p_r(i_a, Y5) & ((Y5 = i_a) | (Y5 = i_b)))))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : ($false => $true))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : ~(dp_d(X8, V9) & $false))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z24 : obj] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, X10) & (![V15 : dat] : ~(dp_d(Y12, V15) & ((V15 = lit_int_0)))) & p_r(Y13, X10) & (![V16 : dat] : ~(dp_d(Y13, V16) & ((V16 = lit_int_0)))) & p_r(Y14, X10) & (![V17 : dat] : ~(dp_d(Y14, V17) & ((V17 = lit_int_0))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y11) & (![V21 : dat] : ~(dp_d(Y18, V21) & ((V21 = lit_int_0)))) & p_r(Y19, Y11) & (![V22 : dat] : ~(dp_d(Y19, V22) & ((V22 = lit_int_0)))) & p_r(Y20, Y11) & (![V23 : dat] : ~(dp_d(Y20, V23) & ((V23 = lit_int_0))))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))) & named(Z24) & $true & $true) => (X10 = Y11)))).
tff(ax_6, axiom, ((?[Y25 : obj] : (p_r(Y25, i_b) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y26, Y25) & p_s(Y26, i_a) & p_r(Y27, Y25) & p_s(Y27, i_a) & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y28, Y25) & p_s(Y28, i_a) & p_r(Y29, Y25) & p_s(Y29, i_a) & p_r(Y30, Y25) & p_s(Y30, i_a)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))))) & (![Y31 : obj, Y32 : obj] : ((p_r(Y31, i_b) & ((?[Y33 : obj, Y34 : obj] : (p_r(Y33, Y31) & p_s(Y33, i_a) & p_r(Y34, Y31) & p_s(Y34, i_a) & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y35, Y31) & p_s(Y35, i_a) & p_r(Y36, Y31) & p_s(Y36, i_a) & p_r(Y37, Y31) & p_s(Y37, i_a)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & p_r(Y32, i_b) & ((?[Y38 : obj, Y39 : obj] : (p_r(Y38, Y32) & p_s(Y38, i_a) & p_r(Y39, Y32) & p_s(Y39, i_a) & (Y38 != Y39))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y40, Y32) & p_s(Y40, i_a) & p_r(Y41, Y32) & p_s(Y41, i_a) & p_r(Y42, Y32) & p_s(Y42, i_a)) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42)))))) => ((Y31 = Y32)))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
