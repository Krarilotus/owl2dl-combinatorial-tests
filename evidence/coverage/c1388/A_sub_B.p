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
tff(ax_1, axiom, (![X1 : obj] : (p_s(X1, X1) <=> (![Y2 : obj, Y3 : obj] : ((p_s(Y2, X1) & p_r(Y2, i_b) & p_s(Y3, X1) & p_r(Y3, i_b)) => ((Y2 = Y3))))))).
tff(ax_2, axiom, (![X4 : obj, X5 : obj, X6 : obj] : ((p_s(X5, X4) & $true) => $true))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj, Z21 : obj, W22 : dat] : ((named(X7) & named(Y8) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_s(X7, Y9) & ($true & (![Y12 : obj] : ~(p_r(Y9, Y12) & $true))) & p_s(X7, Y10) & ($true & (![Y13 : obj] : ~(p_r(Y10, Y13) & $true))) & p_s(X7, Y11) & ($true & (![Y14 : obj] : ~(p_r(Y11, Y14) & $true)))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y8, Y15) & ($true & (![Y18 : obj] : ~(p_r(Y15, Y18) & $true))) & p_s(Y8, Y16) & ($true & (![Y19 : obj] : ~(p_r(Y16, Y19) & $true))) & p_s(Y8, Y17) & ($true & (![Y20 : obj] : ~(p_r(Y17, Y20) & $true)))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & named(Z21) & $true & $true & dp_d(X7, W22) & dp_d(Y8, W22)) => (X7 = Y8)))).
tff(ax_4, axiom, (?[Y23 : obj] : (p_s(i_b, Y23) & (~(p_r(i_b, Y23)))))).
tff(ax_5, axiom, (![Y24 : obj, Y25 : obj] : ((p_s(i_a, Y24) & ((?[Y26 : obj] : (p_r(Y26, Y24) & p_s(Y26, Y26))) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y24) & p_s(Y27, Y27) & p_r(Y28, Y24) & p_s(Y28, Y28)) => ((Y27 = Y28))))) & p_s(i_a, Y25) & ((?[Y29 : obj] : (p_r(Y29, Y25) & p_s(Y29, Y29))) & (![Y30 : obj, Y31 : obj] : ((p_r(Y30, Y25) & p_s(Y30, Y30) & p_r(Y31, Y25) & p_s(Y31, Y31)) => ((Y30 = Y31)))))) => ((Y24 = Y25))))).
tff(ax_6, axiom, dp_d(i_a, lit_int_1)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
