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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X2, X1) & p_s(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => (?[Y6 : obj] : (p_s(X4, Y6) & (?[Y7 : obj] : ($true & p_r(Y7, Y7)))))))).
tff(ax_3, axiom, (![X8 : obj, V9 : dat] : ~(dp_d(X8, V9) & $false))).
tff(ax_4, axiom, (![X10 : obj, V11 : dat] : ($false => ((?[Y12 : obj] : (p_r(Y12, X10) & ($true & (![Y13 : obj] : ~(p_r(Y12, Y13) & p_s(Y13, Y13)))))) & (![Y14 : obj, Y15 : obj] : ((p_r(Y14, X10) & ($true & (![Y16 : obj] : ~(p_r(Y14, Y16) & p_s(Y16, Y16)))) & p_r(Y15, X10) & ($true & (![Y17 : obj] : ~(p_r(Y15, Y17) & p_s(Y17, Y17))))) => ((Y14 = Y15)))))))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, Z36 : obj] : ((named(X18) & named(Y19) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, X18) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y20, Y22) & p_r(Y22, i_b) & p_s(Y20, Y23) & p_r(Y23, i_b) & p_s(Y20, Y24) & p_r(Y24, i_b)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & p_r(Y21, X18) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y21, Y25) & p_r(Y25, i_b) & p_s(Y21, Y26) & p_r(Y26, i_b) & p_s(Y21, Y27) & p_r(Y27, i_b)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) => ((Y20 = Y21)))) & (![Y28 : obj, Y29 : obj] : ((p_r(Y28, Y19) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y28, Y30) & p_r(Y30, i_b) & p_s(Y28, Y31) & p_r(Y31, i_b) & p_s(Y28, Y32) & p_r(Y32, i_b)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & p_r(Y29, Y19) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y29, Y33) & p_r(Y33, i_b) & p_s(Y29, Y34) & p_r(Y34, i_b) & p_s(Y29, Y35) & p_r(Y35, i_b)) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) => ((Y28 = Y29)))) & named(Z36) & p_r(X18, Z36) & p_r(Y19, Z36)) => (X18 = Y19)))).
tff(ax_6, axiom, ~(p_s(i_a, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
