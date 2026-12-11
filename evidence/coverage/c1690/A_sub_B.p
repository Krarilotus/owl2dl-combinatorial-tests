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
tff(ax_1, axiom, (![X1 : obj] : ((![Y2 : obj] : ~(p_r(X1, Y2) & dp_d(Y2, lit_int_1))) => $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (![Y5 : obj] : (p_s(Y4, Y5) => (?[Y6 : obj] : (p_r(Y5, Y6) & $true))))))).
tff(ax_3, axiom, (![X7 : obj, X8 : obj, Y9 : obj] : ((p_s(X7, Y9) & p_s(X8, Y9)) => (X7 = X8)))).
tff(ax_4, axiom, (![X10 : obj, V11 : dat] : ($false => (dt_integer(V11) & dt_string(V11))))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, Z34 : obj, W35 : dat] : ((named(X12) & named(Y13) & ((?[Y14 : obj, Y15 : obj] : (p_s(Y14, X12) & (![V16 : dat] : ~(dp_d(Y14, V16) & ((V16 = lit_int_0)))) & p_s(Y15, X12) & (![V17 : dat] : ~(dp_d(Y15, V17) & ((V17 = lit_int_0)))) & (Y14 != Y15))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y18, X12) & (![V21 : dat] : ~(dp_d(Y18, V21) & ((V21 = lit_int_0)))) & p_s(Y19, X12) & (![V22 : dat] : ~(dp_d(Y19, V22) & ((V22 = lit_int_0)))) & p_s(Y20, X12) & (![V23 : dat] : ~(dp_d(Y20, V23) & ((V23 = lit_int_0))))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & ((?[Y24 : obj, Y25 : obj] : (p_s(Y24, Y13) & (![V26 : dat] : ~(dp_d(Y24, V26) & ((V26 = lit_int_0)))) & p_s(Y25, Y13) & (![V27 : dat] : ~(dp_d(Y25, V27) & ((V27 = lit_int_0)))) & (Y24 != Y25))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y13) & (![V31 : dat] : ~(dp_d(Y28, V31) & ((V31 = lit_int_0)))) & p_s(Y29, Y13) & (![V32 : dat] : ~(dp_d(Y29, V32) & ((V32 = lit_int_0)))) & p_s(Y30, Y13) & (![V33 : dat] : ~(dp_d(Y30, V33) & ((V33 = lit_int_0))))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & named(Z34) & p_s(X12, Z34) & p_s(Y13, Z34) & dp_d(X12, W35) & dp_d(Y13, W35)) => (X12 = Y13)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
