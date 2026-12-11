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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_r(X1, Y3) & p_r(X2, Y3)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : ($false => ((V5 = lit_int_0))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z20 : obj, W21 : dat] : ((named(X6) & named(Y7) & ((?[Y8 : obj] : (p_r(Y8, X6) & (?[Y9 : obj] : (p_s(Y8, Y9) & p_s(Y9, i_a))))) & (![Y10 : obj, Y11 : obj] : ((p_r(Y10, X6) & (?[Y12 : obj] : (p_s(Y10, Y12) & p_s(Y12, i_a))) & p_r(Y11, X6) & (?[Y13 : obj] : (p_s(Y11, Y13) & p_s(Y13, i_a)))) => ((Y10 = Y11))))) & ((?[Y14 : obj] : (p_r(Y14, Y7) & (?[Y15 : obj] : (p_s(Y14, Y15) & p_s(Y15, i_a))))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, Y7) & (?[Y18 : obj] : (p_s(Y16, Y18) & p_s(Y18, i_a))) & p_r(Y17, Y7) & (?[Y19 : obj] : (p_s(Y17, Y19) & p_s(Y19, i_a)))) => ((Y16 = Y17))))) & named(Z20) & $true & $true & dp_d(X6, W21) & dp_d(Y7, W21)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X22 : obj, Y23 : obj, Z36 : obj] : ((named(X22) & named(Y23) & ((?[Y24 : obj] : (p_r(Y24, X22) & (![V25 : dat] : (dp_d(Y24, V25) => (dt_integer(V25) & dt_int_le0(V25)))))) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, X22) & (![V28 : dat] : (dp_d(Y26, V28) => (dt_integer(V28) & dt_int_le0(V28)))) & p_r(Y27, X22) & (![V29 : dat] : (dp_d(Y27, V29) => (dt_integer(V29) & dt_int_le0(V29))))) => ((Y26 = Y27))))) & ((?[Y30 : obj] : (p_r(Y30, Y23) & (![V31 : dat] : (dp_d(Y30, V31) => (dt_integer(V31) & dt_int_le0(V31)))))) & (![Y32 : obj, Y33 : obj] : ((p_r(Y32, Y23) & (![V34 : dat] : (dp_d(Y32, V34) => (dt_integer(V34) & dt_int_le0(V34)))) & p_r(Y33, Y23) & (![V35 : dat] : (dp_d(Y33, V35) => (dt_integer(V35) & dt_int_le0(V35))))) => ((Y32 = Y33))))) & named(Z36) & p_r(X22, Z36) & p_r(Y23, Z36)) => (X22 = Y23)))).
tff(ax_5, axiom, $false).
