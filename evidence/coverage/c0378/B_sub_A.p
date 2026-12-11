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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_s(X2, X1) & p_s(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj, Y6 : obj] : ((p_r(Y5, X4) & p_r(Y6, X4)) => (Y5 = Y6)))).
tff(ax_3, axiom, (![X7 : obj] : ~(p_s(X7, X7)))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => (?[Y10 : obj] : (p_r(Y10, X8) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y11, Y10) & p_s(Y11, i_a) & p_r(Y12, Y10) & p_s(Y12, i_a) & p_r(Y13, Y10) & p_s(Y13, i_a)) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, W16 : dat] : ((named(X14) & named(Y15) & $true & $true & dp_d(X14, W16) & dp_d(Y15, W16)) => (X14 = Y15)))).
tff(ax_6, axiom, (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(i_a, Y17) & ((?[Y20 : obj, Y21 : obj] : (p_r(Y17, Y20) & c_A(Y20) & p_r(Y17, Y21) & c_A(Y21) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y17, Y22) & c_A(Y22) & p_r(Y17, Y23) & c_A(Y23) & p_r(Y17, Y24) & c_A(Y24)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & p_r(i_a, Y18) & ((?[Y25 : obj, Y26 : obj] : (p_r(Y18, Y25) & c_A(Y25) & p_r(Y18, Y26) & c_A(Y26) & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y18, Y27) & c_A(Y27) & p_r(Y18, Y28) & c_A(Y28) & p_r(Y18, Y29) & c_A(Y29)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & p_r(i_a, Y19) & ((?[Y30 : obj, Y31 : obj] : (p_r(Y19, Y30) & c_A(Y30) & p_r(Y19, Y31) & c_A(Y31) & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y19, Y32) & c_A(Y32) & p_r(Y19, Y33) & c_A(Y33) & p_r(Y19, Y34) & c_A(Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
