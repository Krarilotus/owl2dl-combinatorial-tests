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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (?[Y3 : obj, Y4 : obj] : (p_r(Y3, Y2) & (![Y5 : obj] : ($false => p_r(Y5, Y5))) & p_r(Y4, Y2) & (![Y6 : obj] : ($false => p_r(Y6, Y6))) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X7 : obj] : ~(p_s(X7, X7)))).
tff(ax_3, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => (((V9 = lit_int_0) | (V9 = lit_int_1)) | (dt_integer(V9) & dt_int_ge1(V9)))))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, W30 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(X10, Y12) & (?[Y15 : obj, Y16 : obj] : (p_r(Y15, Y12) & p_r(i_a, Y15) & p_r(Y16, Y12) & p_r(i_a, Y16) & (Y15 != Y16))) & p_r(X10, Y13) & (?[Y17 : obj, Y18 : obj] : (p_r(Y17, Y13) & p_r(i_a, Y17) & p_r(Y18, Y13) & p_r(i_a, Y18) & (Y17 != Y18))) & p_r(X10, Y14) & (?[Y19 : obj, Y20 : obj] : (p_r(Y19, Y14) & p_r(i_a, Y19) & p_r(Y20, Y14) & p_r(i_a, Y20) & (Y19 != Y20)))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y11, Y21) & (?[Y24 : obj, Y25 : obj] : (p_r(Y24, Y21) & p_r(i_a, Y24) & p_r(Y25, Y21) & p_r(i_a, Y25) & (Y24 != Y25))) & p_r(Y11, Y22) & (?[Y26 : obj, Y27 : obj] : (p_r(Y26, Y22) & p_r(i_a, Y26) & p_r(Y27, Y22) & p_r(i_a, Y27) & (Y26 != Y27))) & p_r(Y11, Y23) & (?[Y28 : obj, Y29 : obj] : (p_r(Y28, Y23) & p_r(i_a, Y28) & p_r(Y29, Y23) & p_r(i_a, Y29) & (Y28 != Y29)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & dp_d(X10, W30) & dp_d(Y11, W30)) => (X10 = Y11)))).
tff(ax_5, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
