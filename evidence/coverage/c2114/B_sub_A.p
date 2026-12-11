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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : (($true & p_s(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_r(X4, Y5) => (![Y6 : obj] : ~(p_r(X4, Y6) & (?[Y7 : obj] : (p_s(Y7, Y6) & p_s(i_b, Y7)))))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj] : (p_s(X8, Y9) => (![Y10 : obj] : ~(p_r(X8, Y10) & (?[Y11 : obj] : (p_s(Y11, Y10) & $true))))))).
tff(ax_4, axiom, (![X12 : obj] : ~(p_r(X12, X12)))).
tff(ax_5, axiom, (![X13 : obj, Y14 : obj, Z25 : obj] : ((named(X13) & named(Y14) & (~(((?[Y15 : obj, Y16 : obj] : (p_s(Y15, X13) & ((Y15 = i_a)) & p_s(Y16, X13) & ((Y16 = i_a)) & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y17, X13) & ((Y17 = i_a)) & p_s(Y18, X13) & ((Y18 = i_a)) & p_s(Y19, X13) & ((Y19 = i_a))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))))) & (~(((?[Y20 : obj, Y21 : obj] : (p_s(Y20, Y14) & ((Y20 = i_a)) & p_s(Y21, Y14) & ((Y21 = i_a)) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y22, Y14) & ((Y22 = i_a)) & p_s(Y23, Y14) & ((Y23 = i_a)) & p_s(Y24, Y14) & ((Y24 = i_a))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))))) & named(Z25) & p_r(X13, Z25) & p_r(Y14, Z25)) => (X13 = Y14)))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z36 : obj] : ((named(X26) & named(Y27) & (![Y28 : obj] : ~(p_s(Y28, X26) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y28, Y29) & $false & p_r(Y28, Y30) & $false & p_r(Y28, Y31) & $false) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))))) & (![Y32 : obj] : ~(p_s(Y32, Y27) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y32, Y33) & $false & p_r(Y32, Y34) & $false & p_r(Y32, Y35) & $false) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))))) & named(Z36) & p_r(X26, Z36) & p_r(Y27, Z36)) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
