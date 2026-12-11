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
tff(ax_1, axiom, (![X1 : obj] : ~((?[V2 : dat] : (dp_d(X1, V2) & ((V2 = lit_int_0)))) & $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z5 : obj] : (($false & $false) => $false))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z8 : obj] : ((named(X6) & named(Y7) & $true & $true & named(Z8) & p_s(X6, Z8) & p_s(Y7, Z8)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z23 : obj] : ((named(X9) & named(Y10) & ((?[Y11 : obj] : (p_s(Y11, X9) & (?[Y12 : obj] : (p_r(Y12, Y11) & ((Y12 = i_a) | (Y12 = i_b)))))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y13, X9) & (?[Y15 : obj] : (p_r(Y15, Y13) & ((Y15 = i_a) | (Y15 = i_b)))) & p_s(Y14, X9) & (?[Y16 : obj] : (p_r(Y16, Y14) & ((Y16 = i_a) | (Y16 = i_b))))) => ((Y13 = Y14))))) & ((?[Y17 : obj] : (p_s(Y17, Y10) & (?[Y18 : obj] : (p_r(Y18, Y17) & ((Y18 = i_a) | (Y18 = i_b)))))) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y10) & (?[Y21 : obj] : (p_r(Y21, Y19) & ((Y21 = i_a) | (Y21 = i_b)))) & p_s(Y20, Y10) & (?[Y22 : obj] : (p_r(Y22, Y20) & ((Y22 = i_a) | (Y22 = i_b))))) => ((Y19 = Y20))))) & named(Z23) & p_s(X9, Z23) & p_s(Y10, Z23)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj, Z38 : obj, W39 : dat] : ((named(X24) & named(Y25) & ((?[Y26 : obj] : (p_r(Y26, X24) & (![V27 : dat] : ~(dp_d(Y26, V27) & dt_string(V27))))) & (![Y28 : obj, Y29 : obj] : ((p_r(Y28, X24) & (![V30 : dat] : ~(dp_d(Y28, V30) & dt_string(V30))) & p_r(Y29, X24) & (![V31 : dat] : ~(dp_d(Y29, V31) & dt_string(V31)))) => ((Y28 = Y29))))) & ((?[Y32 : obj] : (p_r(Y32, Y25) & (![V33 : dat] : ~(dp_d(Y32, V33) & dt_string(V33))))) & (![Y34 : obj, Y35 : obj] : ((p_r(Y34, Y25) & (![V36 : dat] : ~(dp_d(Y34, V36) & dt_string(V36))) & p_r(Y35, Y25) & (![V37 : dat] : ~(dp_d(Y35, V37) & dt_string(V37)))) => ((Y34 = Y35))))) & named(Z38) & p_r(Z38, X24) & p_r(Z38, Y25) & dp_d(X24, W39) & dp_d(Y25, W39)) => (X24 = Y25)))).
tff(ax_6, axiom, ~(p_s(i_b, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
