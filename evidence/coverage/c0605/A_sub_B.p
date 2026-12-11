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
tff(ax_1, axiom, (![X1 : obj] : (((X1 = i_b)) <=> (?[Y2 : obj] : (p_s(Y2, X1) & $true))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) <=> p_s(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ($false => (((V6 = lit_int_0)) & dt_integer(V6))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z17 : obj, W18 : dat] : ((named(X7) & named(Y8) & (?[Y9 : obj, Y10 : obj] : (p_r(Y9, X7) & (![Y11 : obj] : (p_s(Y11, Y9) => $false)) & p_r(Y10, X7) & (![Y12 : obj] : (p_s(Y12, Y10) => $false)) & (Y9 != Y10))) & (?[Y13 : obj, Y14 : obj] : (p_r(Y13, Y8) & (![Y15 : obj] : (p_s(Y15, Y13) => $false)) & p_r(Y14, Y8) & (![Y16 : obj] : (p_s(Y16, Y14) => $false)) & (Y13 != Y14))) & named(Z17) & $true & $true & dp_d(X7, W18) & dp_d(Y8, W18)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z33 : obj, W34 : dat] : ((named(X19) & named(Y20) & ((?[Y21 : obj] : (p_r(Y21, X19) & (![Y22 : obj] : (p_r(Y22, Y21) => dp_d(Y22, lit_int_0))))) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, X19) & (![Y25 : obj] : (p_r(Y25, Y23) => dp_d(Y25, lit_int_0))) & p_r(Y24, X19) & (![Y26 : obj] : (p_r(Y26, Y24) => dp_d(Y26, lit_int_0)))) => ((Y23 = Y24))))) & ((?[Y27 : obj] : (p_r(Y27, Y20) & (![Y28 : obj] : (p_r(Y28, Y27) => dp_d(Y28, lit_int_0))))) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y20) & (![Y31 : obj] : (p_r(Y31, Y29) => dp_d(Y31, lit_int_0))) & p_r(Y30, Y20) & (![Y32 : obj] : (p_r(Y32, Y30) => dp_d(Y32, lit_int_0)))) => ((Y29 = Y30))))) & named(Z33) & $true & $true & dp_d(X19, W34) & dp_d(Y20, W34)) => (X19 = Y20)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
