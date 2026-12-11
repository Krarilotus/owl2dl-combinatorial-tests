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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ($true & (![Y3 : obj] : ~(p_s(X1, Y3) & ($true & (![V4 : dat] : ~($false & dt_integer(V4)))))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => (?[Y7 : obj] : (p_s(Y6, Y7) & ((Y7 = i_a) | (Y7 = i_b))))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj, Y10 : obj] : ((p_r(Y9, X8) & p_r(Y10, X8)) => (Y9 = Y10)))).
tff(ax_4, axiom, (![X11 : obj, V12 : dat] : (dp_d(X11, V12) => (![Y13 : obj] : ($false => (![Y14 : obj] : ($false => p_s(Y14, i_a)))))))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z37 : obj, W38 : dat] : ((named(X15) & named(Y16) & ((?[Y17 : obj, Y18 : obj] : (p_r(Y17, X15) & (![V19 : dat] : (dp_d(Y17, V19) => ((V19 = lit_int_0) | (V19 = lit_int_1)))) & p_r(Y18, X15) & (![V20 : dat] : (dp_d(Y18, V20) => ((V20 = lit_int_0) | (V20 = lit_int_1)))) & (Y17 != Y18))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, X15) & (![V24 : dat] : (dp_d(Y21, V24) => ((V24 = lit_int_0) | (V24 = lit_int_1)))) & p_r(Y22, X15) & (![V25 : dat] : (dp_d(Y22, V25) => ((V25 = lit_int_0) | (V25 = lit_int_1)))) & p_r(Y23, X15) & (![V26 : dat] : (dp_d(Y23, V26) => ((V26 = lit_int_0) | (V26 = lit_int_1))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & ((?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y16) & (![V29 : dat] : (dp_d(Y27, V29) => ((V29 = lit_int_0) | (V29 = lit_int_1)))) & p_r(Y28, Y16) & (![V30 : dat] : (dp_d(Y28, V30) => ((V30 = lit_int_0) | (V30 = lit_int_1)))) & (Y27 != Y28))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y31, Y16) & (![V34 : dat] : (dp_d(Y31, V34) => ((V34 = lit_int_0) | (V34 = lit_int_1)))) & p_r(Y32, Y16) & (![V35 : dat] : (dp_d(Y32, V35) => ((V35 = lit_int_0) | (V35 = lit_int_1)))) & p_r(Y33, Y16) & (![V36 : dat] : (dp_d(Y33, V36) => ((V36 = lit_int_0) | (V36 = lit_int_1))))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & named(Z37) & p_r(Z37, X15) & p_r(Z37, Y16) & dp_d(X15, W38) & dp_d(Y16, W38)) => (X15 = Y16)))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
