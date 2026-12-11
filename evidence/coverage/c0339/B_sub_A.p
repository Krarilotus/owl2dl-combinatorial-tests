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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj] : ($true => dp_d(X1, lit_int_1)))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj] : (p_s(Y3, X2) => ((?[Y4 : obj] : (p_r(X2, Y4) & (![Y5 : obj, Y6 : obj] : ((p_s(Y4, Y5) & ((Y5 = i_a) | (Y5 = i_b)) & p_s(Y4, Y6) & ((Y6 = i_a) | (Y6 = i_b))) => ((Y5 = Y6)))))) & (![Y7 : obj, Y8 : obj] : ((p_r(X2, Y7) & (![Y9 : obj, Y10 : obj] : ((p_s(Y7, Y9) & ((Y9 = i_a) | (Y9 = i_b)) & p_s(Y7, Y10) & ((Y10 = i_a) | (Y10 = i_b))) => ((Y9 = Y10)))) & p_r(X2, Y8) & (![Y11 : obj, Y12 : obj] : ((p_s(Y8, Y11) & ((Y11 = i_a) | (Y11 = i_b)) & p_s(Y8, Y12) & ((Y12 = i_a) | (Y12 = i_b))) => ((Y11 = Y12))))) => ((Y7 = Y8)))))))).
tff(ax_3, axiom, (![X13 : obj, Y14 : obj] : ($true => $true))).
tff(ax_4, axiom, (![X15 : obj, V16 : dat] : ($false => $false))).
tff(ax_5, axiom, (![V17 : dat] : (dt_def_dt(V17) <=> (((V17 = lit_int_1)) & dt_integer(V17))))).
tff(ax_6, axiom, (![X18 : obj, Y19 : obj, Z32 : obj] : ((named(X18) & named(Y19) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, X18) & (![Y23 : obj] : (p_r(Y23, Y20) => dp_d(Y23, lit_int_1))) & p_r(Y21, X18) & (![Y24 : obj] : (p_r(Y24, Y21) => dp_d(Y24, lit_int_1))) & p_r(Y22, X18) & (![Y25 : obj] : (p_r(Y25, Y22) => dp_d(Y25, lit_int_1)))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y19) & (![Y29 : obj] : (p_r(Y29, Y26) => dp_d(Y29, lit_int_1))) & p_r(Y27, Y19) & (![Y30 : obj] : (p_r(Y30, Y27) => dp_d(Y30, lit_int_1))) & p_r(Y28, Y19) & (![Y31 : obj] : (p_r(Y31, Y28) => dp_d(Y31, lit_int_1)))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & named(Z32) & p_s(X18, Z32) & p_s(Y19, Z32)) => (X18 = Y19)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
