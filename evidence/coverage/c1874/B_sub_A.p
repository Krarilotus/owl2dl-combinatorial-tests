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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (p_r(i_a, X1) & p_s(i_b, X1))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z5 : obj] : ((p_s(Y4, X3) & p_s(Z5, Y4)) => p_s(Z5, X3)))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : ($false => (?[Y8 : obj] : ($false & (?[V9 : dat] : (dp_d(Y8, V9) & ((V9 = lit_int_0) | (V9 = lit_int_1))))))))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z18 : obj, W19 : dat] : ((named(X10) & named(Y11) & (![V12 : dat, V13 : dat, V14 : dat] : ((dp_d(X10, V12) & (~((dt_integer(V12) & dt_int_le0(V12)))) & dp_d(X10, V13) & (~((dt_integer(V13) & dt_int_le0(V13)))) & dp_d(X10, V14) & (~((dt_integer(V14) & dt_int_le0(V14))))) => ((V12 = V13) | (V12 = V14) | (V13 = V14)))) & (![V15 : dat, V16 : dat, V17 : dat] : ((dp_d(Y11, V15) & (~((dt_integer(V15) & dt_int_le0(V15)))) & dp_d(Y11, V16) & (~((dt_integer(V16) & dt_int_le0(V16)))) & dp_d(Y11, V17) & (~((dt_integer(V17) & dt_int_le0(V17))))) => ((V15 = V16) | (V15 = V17) | (V16 = V17)))) & named(Z18) & p_r(Z18, X10) & p_r(Z18, Y11) & dp_d(X10, W19) & dp_d(Y11, W19)) => (X10 = Y11)))).
tff(ax_5, axiom, (?[Y20 : obj, Y21 : obj] : (p_r(Y20, i_b) & (?[Y22 : obj, Y23 : obj] : (p_r(Y20, Y22) & p_r(Y22, Y22) & p_r(Y20, Y23) & p_r(Y23, Y23) & (Y22 != Y23))) & p_r(Y21, i_b) & (?[Y24 : obj, Y25 : obj] : (p_r(Y21, Y24) & p_r(Y24, Y24) & p_r(Y21, Y25) & p_r(Y25, Y25) & (Y24 != Y25))) & (Y20 != Y21)))).
tff(ax_6, axiom, ~(dp_d(i_b, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
