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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ~(p_s(X3, Y4) & p_r(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => (![Y7 : obj] : (p_s(Y7, X5) => ((?[V8 : dat, V9 : dat] : (dp_d(Y7, V8) & $true & dp_d(Y7, V9) & $true & (V8 != V9))) & (![V10 : dat, V11 : dat, V12 : dat] : ((dp_d(Y7, V10) & $true & dp_d(Y7, V11) & $true & dp_d(Y7, V12) & $true) => ((V10 = V11) | (V10 = V12) | (V11 = V12)))))))))).
tff(ax_4, axiom, (![X13 : obj] : ~(p_s(X13, X13)))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, Z24 : obj, W25 : dat] : ((named(X14) & named(Y15) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, X14) & ($true & (![Y18 : obj] : ~(p_r(Y16, Y18) & dp_d(Y18, lit_int_1)))) & p_r(Y17, X14) & ($true & (![Y19 : obj] : ~(p_r(Y17, Y19) & dp_d(Y19, lit_int_1))))) => ((Y16 = Y17)))) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, Y15) & ($true & (![Y22 : obj] : ~(p_r(Y20, Y22) & dp_d(Y22, lit_int_1)))) & p_r(Y21, Y15) & ($true & (![Y23 : obj] : ~(p_r(Y21, Y23) & dp_d(Y23, lit_int_1))))) => ((Y20 = Y21)))) & named(Z24) & p_r(Z24, X14) & p_r(Z24, Y15) & dp_d(X14, W25) & dp_d(Y15, W25)) => (X14 = Y15)))).
tff(ax_6, axiom, (![Y26 : obj, Y27 : obj] : ((p_s(i_b, Y26) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y26, Y28) & p_s(Y28, i_b) & p_r(Y26, Y29) & p_s(Y29, i_b) & p_r(Y26, Y30) & p_s(Y30, i_b)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & p_s(i_b, Y27) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y27, Y31) & p_s(Y31, i_b) & p_r(Y27, Y32) & p_s(Y32, i_b) & p_r(Y27, Y33) & p_s(Y33, i_b)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) => ((Y26 = Y27))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
