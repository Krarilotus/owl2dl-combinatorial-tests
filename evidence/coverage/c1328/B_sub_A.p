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
tff(ax_1, axiom, (![X1 : obj] : (p_r(i_a, X1) => (![Y2 : obj, Y3 : obj] : ((p_s(Y2, X1) & $true & p_s(Y3, X1) & $true) => ((Y2 = Y3))))))).
tff(ax_2, axiom, (![X4 : obj] : ~(((?[V5 : dat, V6 : dat] : (dp_d(X4, V5) & (dt_integer(V5) & dt_int_ge1(V5)) & dp_d(X4, V6) & (dt_integer(V6) & dt_int_ge1(V6)) & (V5 != V6))) & (![V7 : dat, V8 : dat, V9 : dat] : ((dp_d(X4, V7) & (dt_integer(V7) & dt_int_ge1(V7)) & dp_d(X4, V8) & (dt_integer(V8) & dt_int_ge1(V8)) & dp_d(X4, V9) & (dt_integer(V9) & dt_int_ge1(V9))) => ((V7 = V8) | (V7 = V9) | (V8 = V9))))) & p_s(i_b, X4)))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj] : (p_s(X10, Y11) <=> p_s(Y11, X10)))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj, Z26 : obj] : ((named(X12) & named(Y13) & (?[Y14 : obj, Y15 : obj] : (p_r(X12, Y14) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, Y14) & p_r(Y16, i_b) & p_r(Y17, Y14) & p_r(Y17, i_b)) => ((Y16 = Y17)))) & p_r(X12, Y15) & (![Y18 : obj, Y19 : obj] : ((p_r(Y18, Y15) & p_r(Y18, i_b) & p_r(Y19, Y15) & p_r(Y19, i_b)) => ((Y18 = Y19)))) & (Y14 != Y15))) & (?[Y20 : obj, Y21 : obj] : (p_r(Y13, Y20) & (![Y22 : obj, Y23 : obj] : ((p_r(Y22, Y20) & p_r(Y22, i_b) & p_r(Y23, Y20) & p_r(Y23, i_b)) => ((Y22 = Y23)))) & p_r(Y13, Y21) & (![Y24 : obj, Y25 : obj] : ((p_r(Y24, Y21) & p_r(Y24, i_b) & p_r(Y25, Y21) & p_r(Y25, i_b)) => ((Y24 = Y25)))) & (Y20 != Y21))) & named(Z26) & p_s(X12, Z26) & p_s(Y13, Z26)) => (X12 = Y13)))).
tff(ax_5, axiom, (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(i_b, Y27) & (?[Y30 : obj] : ($true & p_s(Y30, i_b))) & p_r(i_b, Y28) & (?[Y31 : obj] : ($true & p_s(Y31, i_b))) & p_r(i_b, Y29) & (?[Y32 : obj] : ($true & p_s(Y32, i_b)))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))).
tff(ax_6, axiom, dp_d(i_a, lit_int_1)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
