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
tff(ax_1, axiom, (![X1 : obj] : ~(((?[Y2 : obj] : (p_r(X1, Y2) & ((Y2 = i_a)))) & (![Y3 : obj, Y4 : obj] : ((p_r(X1, Y3) & ((Y3 = i_a)) & p_r(X1, Y4) & ((Y4 = i_a))) => ((Y3 = Y4))))) & $false))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : ($true => $true))).
tff(ax_3, axiom, (![X7 : obj, X8 : obj, Y9 : obj] : ((p_r(Y9, X7) & p_r(Y9, X8)) => (X7 = X8)))).
tff(ax_4, axiom, (![X10 : obj, V11 : dat] : (dp_d(X10, V11) => ($true & dt_integer(V11))))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, Z32 : obj] : ((named(X12) & named(Y13) & ((?[Y14 : obj] : (p_r(Y14, X12) & (?[Y15 : obj, Y16 : obj] : (p_s(Y14, Y15) & dp_d(Y15, lit_int_0) & p_s(Y14, Y16) & dp_d(Y16, lit_int_0) & (Y15 != Y16))))) & (![Y17 : obj, Y18 : obj] : ((p_r(Y17, X12) & (?[Y19 : obj, Y20 : obj] : (p_s(Y17, Y19) & dp_d(Y19, lit_int_0) & p_s(Y17, Y20) & dp_d(Y20, lit_int_0) & (Y19 != Y20))) & p_r(Y18, X12) & (?[Y21 : obj, Y22 : obj] : (p_s(Y18, Y21) & dp_d(Y21, lit_int_0) & p_s(Y18, Y22) & dp_d(Y22, lit_int_0) & (Y21 != Y22)))) => ((Y17 = Y18))))) & ((?[Y23 : obj] : (p_r(Y23, Y13) & (?[Y24 : obj, Y25 : obj] : (p_s(Y23, Y24) & dp_d(Y24, lit_int_0) & p_s(Y23, Y25) & dp_d(Y25, lit_int_0) & (Y24 != Y25))))) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, Y13) & (?[Y28 : obj, Y29 : obj] : (p_s(Y26, Y28) & dp_d(Y28, lit_int_0) & p_s(Y26, Y29) & dp_d(Y29, lit_int_0) & (Y28 != Y29))) & p_r(Y27, Y13) & (?[Y30 : obj, Y31 : obj] : (p_s(Y27, Y30) & dp_d(Y30, lit_int_0) & p_s(Y27, Y31) & dp_d(Y31, lit_int_0) & (Y30 != Y31)))) => ((Y26 = Y27))))) & named(Z32) & $true & $true) => (X12 = Y13)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
