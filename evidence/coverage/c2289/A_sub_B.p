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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) <=> p_r(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => (p_s(i_b, X3) & $true)))).
tff(ax_3, axiom, (![X5 : obj, X6 : obj, Y7 : obj] : ((p_s(X5, Y7) & p_s(X6, Y7)) => (X5 = X6)))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : ~(dp_d(X8, V9) & $false))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z36 : obj] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj] : ((p_r(Y12, X10) & ((?[Y14 : obj, Y15 : obj] : (p_r(Y14, Y12) & c_B(Y14) & p_r(Y15, Y12) & c_B(Y15) & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y16, Y12) & c_B(Y16) & p_r(Y17, Y12) & c_B(Y17) & p_r(Y18, Y12) & c_B(Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) & p_r(Y13, X10) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y19, Y13) & c_B(Y19) & p_r(Y20, Y13) & c_B(Y20) & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, Y13) & c_B(Y21) & p_r(Y22, Y13) & c_B(Y22) & p_r(Y23, Y13) & c_B(Y23)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))))) => ((Y12 = Y13)))) & (![Y24 : obj, Y25 : obj] : ((p_r(Y24, Y11) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y26, Y24) & c_B(Y26) & p_r(Y27, Y24) & c_B(Y27) & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y28, Y24) & c_B(Y28) & p_r(Y29, Y24) & c_B(Y29) & p_r(Y30, Y24) & c_B(Y30)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & p_r(Y25, Y11) & ((?[Y31 : obj, Y32 : obj] : (p_r(Y31, Y25) & c_B(Y31) & p_r(Y32, Y25) & c_B(Y32) & (Y31 != Y32))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y33, Y25) & c_B(Y33) & p_r(Y34, Y25) & c_B(Y34) & p_r(Y35, Y25) & c_B(Y35)) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))))) => ((Y24 = Y25)))) & named(Z36) & p_r(Z36, X10) & p_r(Z36, Y11)) => (X10 = Y11)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
