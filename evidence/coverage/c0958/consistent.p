% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj] : (((X1 = i_a) | (X1 = i_b)) <=> (?[Y2 : obj] : ($false & p_r(Y2, Y2)))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => ((?[Y5 : obj, Y6 : obj] : (p_r(Y5, X3) & (?[Y7 : obj] : (p_s(Y7, Y5) & ((Y7 = i_a)))) & p_r(Y6, X3) & (?[Y8 : obj] : (p_s(Y8, Y6) & ((Y8 = i_a)))) & (Y5 != Y6))) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y9, X3) & (?[Y12 : obj] : (p_s(Y12, Y9) & ((Y12 = i_a)))) & p_r(Y10, X3) & (?[Y13 : obj] : (p_s(Y13, Y10) & ((Y13 = i_a)))) & p_r(Y11, X3) & (?[Y14 : obj] : (p_s(Y14, Y11) & ((Y14 = i_a))))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))))))).
tff(ax_3, axiom, (![X15 : obj, V16 : dat] : (dp_d(X15, V16) => (![V17 : dat] : (dp_d(X15, V17) => (~(((V17 = lit_int_0) | (V17 = lit_int_1))))))))).
tff(ax_4, axiom, (![X18 : obj, Y19 : obj, Z28 : obj, W29 : dat] : ((named(X18) & named(Y19) & (![Y20 : obj] : ~(p_r(Y20, X18) & ((?[Y21 : obj] : (p_s(Y21, Y20) & p_s(Y21, i_b))) & (![Y22 : obj, Y23 : obj] : ((p_s(Y22, Y20) & p_s(Y22, i_b) & p_s(Y23, Y20) & p_s(Y23, i_b)) => ((Y22 = Y23))))))) & (![Y24 : obj] : ~(p_r(Y24, Y19) & ((?[Y25 : obj] : (p_s(Y25, Y24) & p_s(Y25, i_b))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y26, Y24) & p_s(Y26, i_b) & p_s(Y27, Y24) & p_s(Y27, i_b)) => ((Y26 = Y27))))))) & named(Z28) & p_r(X18, Z28) & p_r(Y19, Z28) & dp_d(X18, W29) & dp_d(Y19, W29)) => (X18 = Y19)))).
tff(ax_5, axiom, ~($false)).
tff(ax_6, axiom, (i_a != i_b)).
