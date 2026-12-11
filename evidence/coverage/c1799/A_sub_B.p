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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => ((?[Y5 : obj] : (p_r(X3, Y5) & (?[Y6 : obj, Y7 : obj] : (p_r(Y5, Y6) & p_r(Y6, Y6) & p_r(Y5, Y7) & p_r(Y7, Y7) & (Y6 != Y7))))) & (![Y8 : obj, Y9 : obj] : ((p_r(X3, Y8) & (?[Y10 : obj, Y11 : obj] : (p_r(Y8, Y10) & p_r(Y10, Y10) & p_r(Y8, Y11) & p_r(Y11, Y11) & (Y10 != Y11))) & p_r(X3, Y9) & (?[Y12 : obj, Y13 : obj] : (p_r(Y9, Y12) & p_r(Y12, Y12) & p_r(Y9, Y13) & p_r(Y13, Y13) & (Y12 != Y13)))) => ((Y8 = Y9)))))))).
tff(ax_3, axiom, (![X14 : obj, Y15 : obj] : (p_s(Y15, X14) => ($false & p_r(X14, i_a))))).
tff(ax_4, axiom, (![X16 : obj, V17 : dat] : ($false => ($true & (![Y18 : obj] : ~(p_s(Y18, X16) & (![V19 : dat, V20 : dat] : ((dp_d(Y18, V19) & ((V19 = lit_int_0)) & dp_d(Y18, V20) & ((V20 = lit_int_0))) => ((V19 = V20)))))))))).
tff(ax_5, axiom, (![V21 : dat] : (dt_def_dt(V21) <=> (((V21 = lit_int_0)) & (dt_integer(V21) & dt_int_ge1(V21)))))).
tff(ax_6, axiom, (![X22 : obj, Y23 : obj, W32 : dat] : ((named(X22) & named(Y23) & (![Y24 : obj, Y25 : obj] : ((p_r(X22, Y24) & (?[Y26 : obj] : (p_r(Y26, Y24) & p_r(i_b, Y26))) & p_r(X22, Y25) & (?[Y27 : obj] : (p_r(Y27, Y25) & p_r(i_b, Y27)))) => ((Y24 = Y25)))) & (![Y28 : obj, Y29 : obj] : ((p_r(Y23, Y28) & (?[Y30 : obj] : (p_r(Y30, Y28) & p_r(i_b, Y30))) & p_r(Y23, Y29) & (?[Y31 : obj] : (p_r(Y31, Y29) & p_r(i_b, Y31)))) => ((Y28 = Y29)))) & dp_d(X22, W32) & dp_d(Y23, W32)) => (X22 = Y23)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
