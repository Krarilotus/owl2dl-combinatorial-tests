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
tff(ax_1, axiom, (![X1 : obj] : ~($false & (?[Y2 : obj] : (p_r(Y2, X1) & $false))))).
tff(ax_2, axiom, (![X3 : obj] : (c_A(X3) <=> ($true | (?[Y4 : obj] : (p_s(X3, Y4) & p_r(Y4, Y4))))))).
tff(ax_3, axiom, (![X5 : obj] : ~($true & (?[Y6 : obj] : (p_s(X5, Y6) & p_r(Y6, Y6)))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : (p_r(X7, Y8) <=> p_s(X7, Y8)))).
tff(ax_5, axiom, (![X9 : obj, Y10 : obj] : ~(p_r(X9, Y10) & p_r(Y10, X9)))).
tff(ax_6, axiom, (![X11 : obj, Y12 : obj] : ($true => ($true & (![Y13 : obj] : ~(p_s(Y13, Y12) & ((?[Y14 : obj, Y15 : obj] : (p_s(Y14, Y13) & p_r(i_a, Y14) & p_s(Y15, Y13) & p_r(i_a, Y15) & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, Y13) & p_r(i_a, Y16) & p_s(Y17, Y13) & p_r(i_a, Y17) & p_s(Y18, Y13) & p_r(i_a, Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))))))))).
tff(ax_7, axiom, (![X19 : obj, Y20 : obj, Z29 : obj, W30 : dat] : ((named(X19) & named(Y20) & (![Y21 : obj, Y22 : obj] : ((p_r(X19, Y21) & (?[V23 : dat] : (dp_d(Y21, V23) & ((V23 = lit_int_0)))) & p_r(X19, Y22) & (?[V24 : dat] : (dp_d(Y22, V24) & ((V24 = lit_int_0))))) => ((Y21 = Y22)))) & (![Y25 : obj, Y26 : obj] : ((p_r(Y20, Y25) & (?[V27 : dat] : (dp_d(Y25, V27) & ((V27 = lit_int_0)))) & p_r(Y20, Y26) & (?[V28 : dat] : (dp_d(Y26, V28) & ((V28 = lit_int_0))))) => ((Y25 = Y26)))) & named(Z29) & p_r(Z29, X19) & p_r(Z29, Y20) & dp_d(X19, W30) & dp_d(Y20, W30)) => (X19 = Y20)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
