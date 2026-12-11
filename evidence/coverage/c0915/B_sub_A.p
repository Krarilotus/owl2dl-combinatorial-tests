% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_r(Y3, X1) & p_r(Y3, X2)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : ($false => $true))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : ($false => ($true & dt_string(V7))))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z46 : obj] : ((named(X8) & named(Y9) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(X8, Y10) & ((?[Y13 : obj, Y14 : obj] : (p_r(Y10, Y13) & ((Y13 = i_b)) & p_r(Y10, Y14) & ((Y14 = i_b)) & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y10, Y15) & ((Y15 = i_b)) & p_r(Y10, Y16) & ((Y16 = i_b)) & p_r(Y10, Y17) & ((Y17 = i_b))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & p_s(X8, Y11) & ((?[Y18 : obj, Y19 : obj] : (p_r(Y11, Y18) & ((Y18 = i_b)) & p_r(Y11, Y19) & ((Y19 = i_b)) & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y11, Y20) & ((Y20 = i_b)) & p_r(Y11, Y21) & ((Y21 = i_b)) & p_r(Y11, Y22) & ((Y22 = i_b))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & p_s(X8, Y12) & ((?[Y23 : obj, Y24 : obj] : (p_r(Y12, Y23) & ((Y23 = i_b)) & p_r(Y12, Y24) & ((Y24 = i_b)) & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y12, Y25) & ((Y25 = i_b)) & p_r(Y12, Y26) & ((Y26 = i_b)) & p_r(Y12, Y27) & ((Y27 = i_b))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y9, Y28) & ((?[Y31 : obj, Y32 : obj] : (p_r(Y28, Y31) & ((Y31 = i_b)) & p_r(Y28, Y32) & ((Y32 = i_b)) & (Y31 != Y32))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y28, Y33) & ((Y33 = i_b)) & p_r(Y28, Y34) & ((Y34 = i_b)) & p_r(Y28, Y35) & ((Y35 = i_b))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & p_s(Y9, Y29) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y29, Y36) & ((Y36 = i_b)) & p_r(Y29, Y37) & ((Y37 = i_b)) & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y29, Y38) & ((Y38 = i_b)) & p_r(Y29, Y39) & ((Y39 = i_b)) & p_r(Y29, Y40) & ((Y40 = i_b))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & p_s(Y9, Y30) & ((?[Y41 : obj, Y42 : obj] : (p_r(Y30, Y41) & ((Y41 = i_b)) & p_r(Y30, Y42) & ((Y42 = i_b)) & (Y41 != Y42))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y30, Y43) & ((Y43 = i_b)) & p_r(Y30, Y44) & ((Y44 = i_b)) & p_r(Y30, Y45) & ((Y45 = i_b))) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & named(Z46) & p_s(Z46, X8) & p_s(Z46, Y9)) => (X8 = Y9)))).
tff(ax_5, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
