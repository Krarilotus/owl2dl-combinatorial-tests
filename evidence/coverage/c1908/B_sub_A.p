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
tff(ax_1, axiom, (![X1 : obj] : (p_r(i_b, X1) => (![Y2 : obj] : ~(p_s(X1, Y2) & p_r(Y2, Y2)))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => p_r(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => $true))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat] : (dp_d(X7, V8) => (((V8 = lit_int_0)) | (dt_integer(V8) & dt_int_le0(V8)))))).
tff(ax_5, axiom, (![X9 : obj, Y10 : obj, Z35 : obj] : ((named(X9) & named(Y10) & ((?[Y11 : obj] : (p_s(Y11, X9) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y11, Y12) & $true & p_s(Y11, Y13) & $true & p_s(Y11, Y14) & $true) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, X9) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y15, Y17) & $true & p_s(Y15, Y18) & $true & p_s(Y15, Y19) & $true) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & p_s(Y16, X9) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y16, Y20) & $true & p_s(Y16, Y21) & $true & p_s(Y16, Y22) & $true) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) => ((Y15 = Y16))))) & ((?[Y23 : obj] : (p_s(Y23, Y10) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y23, Y24) & $true & p_s(Y23, Y25) & $true & p_s(Y23, Y26) & $true) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))))) & (![Y27 : obj, Y28 : obj] : ((p_s(Y27, Y10) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y27, Y29) & $true & p_s(Y27, Y30) & $true & p_s(Y27, Y31) & $true) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_s(Y28, Y10) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y28, Y32) & $true & p_s(Y28, Y33) & $true & p_s(Y28, Y34) & $true) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) => ((Y27 = Y28))))) & named(Z35) & p_s(Z35, X9) & p_s(Z35, Y10)) => (X9 = Y10)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
