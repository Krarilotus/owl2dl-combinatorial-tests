% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => (?[Y5 : obj] : (p_s(Y5, Y4) & (![Y6 : obj] : ~(p_r(Y6, Y5) & p_r(i_a, Y6)))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => ((?[Y9 : obj] : (p_r(Y8, Y9) & ($true & (![Y10 : obj] : ~(p_r(Y9, Y10) & p_r(Y10, Y10)))))) & (![Y11 : obj, Y12 : obj] : ((p_r(Y8, Y11) & ($true & (![Y13 : obj] : ~(p_r(Y11, Y13) & p_r(Y13, Y13)))) & p_r(Y8, Y12) & ($true & (![Y14 : obj] : ~(p_r(Y12, Y14) & p_r(Y14, Y14))))) => ((Y11 = Y12)))))))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj] : ($true => ((?[Y17 : obj, Y18 : obj] : (p_r(Y17, Y16) & (![V19 : dat, V20 : dat, V21 : dat] : ((dp_d(Y17, V19) & dt_string(V19) & dp_d(Y17, V20) & dt_string(V20) & dp_d(Y17, V21) & dt_string(V21)) => ((V19 = V20) | (V19 = V21) | (V20 = V21)))) & p_r(Y18, Y16) & (![V22 : dat, V23 : dat, V24 : dat] : ((dp_d(Y18, V22) & dt_string(V22) & dp_d(Y18, V23) & dt_string(V23) & dp_d(Y18, V24) & dt_string(V24)) => ((V22 = V23) | (V22 = V24) | (V23 = V24)))) & (Y17 != Y18))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y16) & (![V28 : dat, V29 : dat, V30 : dat] : ((dp_d(Y25, V28) & dt_string(V28) & dp_d(Y25, V29) & dt_string(V29) & dp_d(Y25, V30) & dt_string(V30)) => ((V28 = V29) | (V28 = V30) | (V29 = V30)))) & p_r(Y26, Y16) & (![V31 : dat, V32 : dat, V33 : dat] : ((dp_d(Y26, V31) & dt_string(V31) & dp_d(Y26, V32) & dt_string(V32) & dp_d(Y26, V33) & dt_string(V33)) => ((V31 = V32) | (V31 = V33) | (V32 = V33)))) & p_r(Y27, Y16) & (![V34 : dat, V35 : dat, V36 : dat] : ((dp_d(Y27, V34) & dt_string(V34) & dp_d(Y27, V35) & dt_string(V35) & dp_d(Y27, V36) & dt_string(V36)) => ((V34 = V35) | (V34 = V36) | (V35 = V36))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))))).
tff(ax_5, axiom, (![X37 : obj, X38 : obj, Y39 : obj] : ((p_r(Y39, X37) & p_r(Y39, X38)) => (X37 = X38)))).
tff(ax_6, axiom, (![X40 : obj] : p_r(X40, X40))).
