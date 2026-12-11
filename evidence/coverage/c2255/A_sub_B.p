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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![Y3 : obj] : (p_r(Y3, Y2) => (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_r(Y3, Y4) & ((Y4 = i_a) | (Y4 = i_b)) & p_r(Y3, Y5) & ((Y5 = i_a) | (Y5 = i_b)) & p_r(Y3, Y6) & ((Y6 = i_a) | (Y6 = i_b))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj, Z9 : obj] : (($false & $false) => $false))).
tff(ax_3, axiom, (![X10 : obj, V11 : dat] : (dp_d(X10, V11) => (~((~($true))))))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj, Z20 : obj, W21 : dat] : ((named(X12) & named(Y13) & (![Y14 : obj] : (p_r(Y14, X12) => (![Y15 : obj, Y16 : obj] : ((p_r(Y15, Y14) & $true & p_r(Y16, Y14) & $true) => ((Y15 = Y16)))))) & (![Y17 : obj] : (p_r(Y17, Y13) => (![Y18 : obj, Y19 : obj] : ((p_r(Y18, Y17) & $true & p_r(Y19, Y17) & $true) => ((Y18 = Y19)))))) & named(Z20) & p_r(X12, Z20) & p_r(Y13, Z20) & dp_d(X12, W21) & dp_d(Y13, W21)) => (X12 = Y13)))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj, Z32 : obj] : ((named(X22) & named(Y23) & (?[Y24 : obj] : ($false & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y24, Y25) & p_r(Y25, i_b) & p_s(Y24, Y26) & p_r(Y26, i_b) & p_s(Y24, Y27) & p_r(Y27, i_b)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))) & (?[Y28 : obj] : ($false & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y28, Y29) & p_r(Y29, i_b) & p_s(Y28, Y30) & p_r(Y30, i_b) & p_s(Y28, Y31) & p_r(Y31, i_b)) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))))) & named(Z32) & p_s(Z32, X22) & p_s(Z32, Y23)) => (X22 = Y23)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
