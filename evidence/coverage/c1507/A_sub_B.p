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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (c_B(X1) | (?[V2 : dat] : ($false & $true)))))).
tff(ax_2, axiom, (![X3 : obj] : ~(c_B(X3) & (?[V4 : dat] : ($false & $true))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => p_s(Y6, X5)))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat, V9 : dat] : ((dp_d(X7, V8) & dp_d(X7, V9)) => (V8 = V9)))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z28 : obj, W29 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj] : ((p_s(Y12, X10) & ((?[Y14 : obj] : (p_s(Y12, Y14) & ((Y14 = i_a)))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y12, Y15) & ((Y15 = i_a)) & p_s(Y12, Y16) & ((Y16 = i_a))) => ((Y15 = Y16))))) & p_s(Y13, X10) & ((?[Y17 : obj] : (p_s(Y13, Y17) & ((Y17 = i_a)))) & (![Y18 : obj, Y19 : obj] : ((p_s(Y13, Y18) & ((Y18 = i_a)) & p_s(Y13, Y19) & ((Y19 = i_a))) => ((Y18 = Y19)))))) => ((Y12 = Y13)))) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, Y11) & ((?[Y22 : obj] : (p_s(Y20, Y22) & ((Y22 = i_a)))) & (![Y23 : obj, Y24 : obj] : ((p_s(Y20, Y23) & ((Y23 = i_a)) & p_s(Y20, Y24) & ((Y24 = i_a))) => ((Y23 = Y24))))) & p_s(Y21, Y11) & ((?[Y25 : obj] : (p_s(Y21, Y25) & ((Y25 = i_a)))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y21, Y26) & ((Y26 = i_a)) & p_s(Y21, Y27) & ((Y27 = i_a))) => ((Y26 = Y27)))))) => ((Y20 = Y21)))) & named(Z28) & p_r(Z28, X10) & p_r(Z28, Y11) & dp_d(X10, W29) & dp_d(Y11, W29)) => (X10 = Y11)))).
tff(ax_6, axiom, (![X30 : obj, Y31 : obj, Z36 : obj] : ((named(X30) & named(Y31) & (![Y32 : obj] : ~(p_r(Y32, X30) & (![Y33 : obj] : (p_r(Y32, Y33) => p_s(i_b, Y33))))) & (![Y34 : obj] : ~(p_r(Y34, Y31) & (![Y35 : obj] : (p_r(Y34, Y35) => p_s(i_b, Y35))))) & named(Z36) & p_r(Z36, X30) & p_r(Z36, Y31)) => (X30 = Y31)))).
tff(ax_7, axiom, (![Y37 : obj] : ~(p_r(i_b, Y37) & (![Y38 : obj, Y39 : obj] : ((p_r(Y38, Y37) & p_s(i_b, Y38) & p_r(Y39, Y37) & p_s(i_b, Y39)) => ((Y38 = Y39))))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
