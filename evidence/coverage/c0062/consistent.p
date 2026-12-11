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
tff(ax_1, axiom, (![X1 : obj] : (((?[V2 : dat] : (dp_d(X1, V2) & (dt_integer(V2) & dt_int_ge1(V2)))) & (![V3 : dat, V4 : dat] : ((dp_d(X1, V3) & (dt_integer(V3) & dt_int_ge1(V3)) & dp_d(X1, V4) & (dt_integer(V4) & dt_int_ge1(V4))) => ((V3 = V4))))) <=> $false))).
tff(ax_2, axiom, (![X5 : obj] : ~(p_s(X5, X5) & (?[Y6 : obj] : (p_r(Y6, X5) & p_s(Y6, Y6)))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($true => (![Y9 : obj] : (p_s(Y9, Y8) => ((?[Y10 : obj, Y11 : obj] : (p_s(Y9, Y10) & ((Y10 = i_a)) & p_s(Y9, Y11) & ((Y11 = i_a)) & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y9, Y12) & ((Y12 = i_a)) & p_s(Y9, Y13) & ((Y13 = i_a)) & p_s(Y9, Y14) & ((Y14 = i_a))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))))))))).
tff(ax_4, axiom, (![X15 : obj, V16 : dat, V17 : dat] : ((dp_d(X15, V16) & dp_d(X15, V17)) => (V16 = V17)))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, Z28 : obj, W29 : dat] : ((named(X18) & named(Y19) & (![Y20 : obj] : ($false => (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y20, Y21) & p_s(Y21, Y21) & p_s(Y20, Y22) & p_s(Y22, Y22) & p_s(Y20, Y23) & p_s(Y23, Y23)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))))) & (![Y24 : obj] : ($false => (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y24, Y25) & p_s(Y25, Y25) & p_s(Y24, Y26) & p_s(Y26, Y26) & p_s(Y24, Y27) & p_s(Y27, Y27)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))) & named(Z28) & p_r(X18, Z28) & p_r(Y19, Z28) & dp_d(X18, W29) & dp_d(Y19, W29)) => (X18 = Y19)))).
tff(ax_6, axiom, ~($true)).
