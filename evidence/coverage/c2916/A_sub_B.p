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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (((?[Y2 : obj, Y3 : obj] : (p_s(X1, Y2) & ((Y2 = i_b)) & p_s(X1, Y3) & ((Y3 = i_b)) & (Y2 != Y3))) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_s(X1, Y4) & ((Y4 = i_b)) & p_s(X1, Y5) & ((Y5 = i_b)) & p_s(X1, Y6) & ((Y6 = i_b))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) | p_s(i_b, X1))))).
tff(ax_2, axiom, (![X7 : obj] : ~(((?[Y8 : obj, Y9 : obj] : (p_s(X7, Y8) & ((Y8 = i_b)) & p_s(X7, Y9) & ((Y9 = i_b)) & (Y8 != Y9))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(X7, Y10) & ((Y10 = i_b)) & p_s(X7, Y11) & ((Y11 = i_b)) & p_s(X7, Y12) & ((Y12 = i_b))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & p_s(i_b, X7)))).
tff(ax_3, axiom, (![X13 : obj, Y14 : obj, Y15 : obj] : ((p_r(X13, Y14) & p_r(X13, Y15)) => (Y14 = Y15)))).
tff(ax_4, axiom, (![X16 : obj, Y17 : obj, Z18 : obj] : (($true & $true) => $true))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z29 : obj] : ((named(X19) & named(Y20) & ($true & (![Y21 : obj] : ~(p_s(X19, Y21) & ((?[Y22 : obj] : (p_s(Y21, Y22) & $false)) & (![Y23 : obj, Y24 : obj] : ((p_s(Y21, Y23) & $false & p_s(Y21, Y24) & $false) => ((Y23 = Y24)))))))) & ($true & (![Y25 : obj] : ~(p_s(Y20, Y25) & ((?[Y26 : obj] : (p_s(Y25, Y26) & $false)) & (![Y27 : obj, Y28 : obj] : ((p_s(Y25, Y27) & $false & p_s(Y25, Y28) & $false) => ((Y27 = Y28)))))))) & named(Z29) & p_s(Z29, X19) & p_s(Z29, Y20)) => (X19 = Y20)))).
tff(ax_6, axiom, (![X30 : obj, Y31 : obj, Z36 : obj, W37 : dat] : ((named(X30) & named(Y31) & (![Y32 : obj] : (p_r(X30, Y32) => (![V33 : dat] : ~(dp_d(Y32, V33) & ((V33 = lit_int_0) | (V33 = lit_int_1)))))) & (![Y34 : obj] : (p_r(Y31, Y34) => (![V35 : dat] : ~(dp_d(Y34, V35) & ((V35 = lit_int_0) | (V35 = lit_int_1)))))) & named(Z36) & p_s(X30, Z36) & p_s(Y31, Z36) & dp_d(X30, W37) & dp_d(Y31, W37)) => (X30 = Y31)))).
tff(ax_7, axiom, ~(dp_d(i_a, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
