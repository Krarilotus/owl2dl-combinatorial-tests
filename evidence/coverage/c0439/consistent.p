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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (((?[Y2 : obj] : (p_r(X1, Y2) & p_r(i_a, Y2))) & (![Y3 : obj, Y4 : obj] : ((p_r(X1, Y3) & p_r(i_a, Y3) & p_r(X1, Y4) & p_r(i_a, Y4)) => ((Y3 = Y4))))) | p_r(i_b, X1))))).
tff(ax_2, axiom, (![X5 : obj] : ~(((?[Y6 : obj] : (p_r(X5, Y6) & p_r(i_a, Y6))) & (![Y7 : obj, Y8 : obj] : ((p_r(X5, Y7) & p_r(i_a, Y7) & p_r(X5, Y8) & p_r(i_a, Y8)) => ((Y7 = Y8))))) & p_r(i_b, X5)))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_r(X9, Y10) => (?[V11 : dat] : ($false & (~(dt_string(V11)))))))).
tff(ax_4, axiom, (![X12 : obj, V13 : dat] : (dp_d(X12, V13) <=> $false))).
tff(ax_5, axiom, (![X14 : obj, V15 : dat] : (dp_d(X14, V15) => (?[Y16 : obj, Y17 : obj] : (p_s(Y16, X14) & (?[Y18 : obj, Y19 : obj] : (p_s(Y18, Y16) & $false & p_s(Y19, Y16) & $false & (Y18 != Y19))) & p_s(Y17, X14) & (?[Y20 : obj, Y21 : obj] : (p_s(Y20, Y17) & $false & p_s(Y21, Y17) & $false & (Y20 != Y21))) & (Y16 != Y17)))))).
tff(ax_6, axiom, (![X22 : obj, Y23 : obj, Z42 : obj] : ((named(X22) & named(Y23) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, X22) & (?[Y27 : obj, Y28 : obj] : (p_s(Y27, Y24) & p_s(Y27, i_b) & p_s(Y28, Y24) & p_s(Y28, i_b) & (Y27 != Y28))) & p_r(Y25, X22) & (?[Y29 : obj, Y30 : obj] : (p_s(Y29, Y25) & p_s(Y29, i_b) & p_s(Y30, Y25) & p_s(Y30, i_b) & (Y29 != Y30))) & p_r(Y26, X22) & (?[Y31 : obj, Y32 : obj] : (p_s(Y31, Y26) & p_s(Y31, i_b) & p_s(Y32, Y26) & p_s(Y32, i_b) & (Y31 != Y32)))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y33, Y23) & (?[Y36 : obj, Y37 : obj] : (p_s(Y36, Y33) & p_s(Y36, i_b) & p_s(Y37, Y33) & p_s(Y37, i_b) & (Y36 != Y37))) & p_r(Y34, Y23) & (?[Y38 : obj, Y39 : obj] : (p_s(Y38, Y34) & p_s(Y38, i_b) & p_s(Y39, Y34) & p_s(Y39, i_b) & (Y38 != Y39))) & p_r(Y35, Y23) & (?[Y40 : obj, Y41 : obj] : (p_s(Y40, Y35) & p_s(Y40, i_b) & p_s(Y41, Y35) & p_s(Y41, i_b) & (Y40 != Y41)))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))) & named(Z42) & $true & $true) => (X22 = Y23)))).
tff(ax_7, axiom, $false).
