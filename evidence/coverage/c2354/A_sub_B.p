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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_s(X3, X3)))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj, Z18 : obj, W19 : dat] : ((named(X4) & named(Y5) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y6, X4) & (?[Y9 : obj] : (p_r(Y6, Y9) & $false)) & p_s(Y7, X4) & (?[Y10 : obj] : (p_r(Y7, Y10) & $false)) & p_s(Y8, X4) & (?[Y11 : obj] : (p_r(Y8, Y11) & $false))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y5) & (?[Y15 : obj] : (p_r(Y12, Y15) & $false)) & p_s(Y13, Y5) & (?[Y16 : obj] : (p_r(Y13, Y16) & $false)) & p_s(Y14, Y5) & (?[Y17 : obj] : (p_r(Y14, Y17) & $false))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & named(Z18) & $true & $true & dp_d(X4, W19) & dp_d(Y5, W19)) => (X4 = Y5)))).
tff(ax_4, axiom, ((?[Y20 : obj, Y21 : obj] : (p_s(Y20, i_a) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y20, Y22) & ((Y22 = i_a) | (Y22 = i_b)) & p_s(Y20, Y23) & ((Y23 = i_a) | (Y23 = i_b)) & p_s(Y20, Y24) & ((Y24 = i_a) | (Y24 = i_b))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & p_s(Y21, i_a) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y21, Y25) & ((Y25 = i_a) | (Y25 = i_b)) & p_s(Y21, Y26) & ((Y26 = i_a) | (Y26 = i_b)) & p_s(Y21, Y27) & ((Y27 = i_a) | (Y27 = i_b))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & (Y20 != Y21))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, i_a) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y28, Y31) & ((Y31 = i_a) | (Y31 = i_b)) & p_s(Y28, Y32) & ((Y32 = i_a) | (Y32 = i_b)) & p_s(Y28, Y33) & ((Y33 = i_a) | (Y33 = i_b))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))) & p_s(Y29, i_a) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_s(Y29, Y34) & ((Y34 = i_a) | (Y34 = i_b)) & p_s(Y29, Y35) & ((Y35 = i_a) | (Y35 = i_b)) & p_s(Y29, Y36) & ((Y36 = i_a) | (Y36 = i_b))) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))) & p_s(Y30, i_a) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_s(Y30, Y37) & ((Y37 = i_a) | (Y37 = i_b)) & p_s(Y30, Y38) & ((Y38 = i_a) | (Y38 = i_b)) & p_s(Y30, Y39) & ((Y39 = i_a) | (Y39 = i_b))) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39))))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))))).
tff(ax_5, axiom, (dp_d(i_b, lit_int_1) | ((i_b = i_a) | (i_b = i_b)))).
tff(ax_6, axiom, ~(p_s(i_b, i_b))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
