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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => ((?[Y5 : obj, Y6 : obj] : (p_s(Y5, Y4) & ((?[Y7 : obj] : (p_s(Y7, Y5) & dp_d(Y7, lit_int_0))) & (![Y8 : obj, Y9 : obj] : ((p_s(Y8, Y5) & dp_d(Y8, lit_int_0) & p_s(Y9, Y5) & dp_d(Y9, lit_int_0)) => ((Y8 = Y9))))) & p_s(Y6, Y4) & ((?[Y10 : obj] : (p_s(Y10, Y6) & dp_d(Y10, lit_int_0))) & (![Y11 : obj, Y12 : obj] : ((p_s(Y11, Y6) & dp_d(Y11, lit_int_0) & p_s(Y12, Y6) & dp_d(Y12, lit_int_0)) => ((Y11 = Y12))))) & (Y5 != Y6))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, Y4) & ((?[Y16 : obj] : (p_s(Y16, Y13) & dp_d(Y16, lit_int_0))) & (![Y17 : obj, Y18 : obj] : ((p_s(Y17, Y13) & dp_d(Y17, lit_int_0) & p_s(Y18, Y13) & dp_d(Y18, lit_int_0)) => ((Y17 = Y18))))) & p_s(Y14, Y4) & ((?[Y19 : obj] : (p_s(Y19, Y14) & dp_d(Y19, lit_int_0))) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, Y14) & dp_d(Y20, lit_int_0) & p_s(Y21, Y14) & dp_d(Y21, lit_int_0)) => ((Y20 = Y21))))) & p_s(Y15, Y4) & ((?[Y22 : obj] : (p_s(Y22, Y15) & dp_d(Y22, lit_int_0))) & (![Y23 : obj, Y24 : obj] : ((p_s(Y23, Y15) & dp_d(Y23, lit_int_0) & p_s(Y24, Y15) & dp_d(Y24, lit_int_0)) => ((Y23 = Y24)))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))))).
tff(ax_3, axiom, (![X25 : obj, Y26 : obj] : (p_r(Y26, X25) => (c_A(Y26) | p_r(i_b, Y26))))).
tff(ax_4, axiom, (![X27 : obj, Y28 : obj, Z29 : obj] : (($false & $false) => $false))).
tff(ax_5, axiom, (![X30 : obj, Y31 : obj, Z36 : obj, W37 : dat] : ((named(X30) & named(Y31) & (?[Y32 : obj] : (p_s(Y32, X30) & ($true & (![Y33 : obj] : ~(p_r(Y33, Y32) & $false))))) & (?[Y34 : obj] : (p_s(Y34, Y31) & ($true & (![Y35 : obj] : ~(p_r(Y35, Y34) & $false))))) & named(Z36) & p_r(X30, Z36) & p_r(Y31, Z36) & dp_d(X30, W37) & dp_d(Y31, W37)) => (X30 = Y31)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
