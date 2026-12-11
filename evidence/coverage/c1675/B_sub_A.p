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
tff(ax_1, axiom, (![X1 : obj] : ~(p_r(X1, X1) & (![Y2 : obj] : ~(p_s(X1, Y2) & p_s(i_b, Y2)))))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_s(X3, X3)))).
tff(ax_3, axiom, (![X4 : obj, V5 : dat] : ($false => (((V5 = lit_int_0) | (V5 = lit_int_1)) & ((V5 = lit_int_0)))))).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj, W28 : dat] : ((named(X6) & named(Y7) & ((?[Y8 : obj, Y9 : obj] : (p_s(Y8, X6) & ($true & (![Y10 : obj] : ~(p_s(Y8, Y10) & $false))) & p_s(Y9, X6) & ($true & (![Y11 : obj] : ~(p_s(Y9, Y11) & $false))) & (Y8 != Y9))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, X6) & ($true & (![Y15 : obj] : ~(p_s(Y12, Y15) & $false))) & p_s(Y13, X6) & ($true & (![Y16 : obj] : ~(p_s(Y13, Y16) & $false))) & p_s(Y14, X6) & ($true & (![Y17 : obj] : ~(p_s(Y14, Y17) & $false)))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & ((?[Y18 : obj, Y19 : obj] : (p_s(Y18, Y7) & ($true & (![Y20 : obj] : ~(p_s(Y18, Y20) & $false))) & p_s(Y19, Y7) & ($true & (![Y21 : obj] : ~(p_s(Y19, Y21) & $false))) & (Y18 != Y19))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y22, Y7) & ($true & (![Y25 : obj] : ~(p_s(Y22, Y25) & $false))) & p_s(Y23, Y7) & ($true & (![Y26 : obj] : ~(p_s(Y23, Y26) & $false))) & p_s(Y24, Y7) & ($true & (![Y27 : obj] : ~(p_s(Y24, Y27) & $false)))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & dp_d(X6, W28) & dp_d(Y7, W28)) => (X6 = Y7)))).
tff(ax_5, axiom, (?[Y29 : obj, Y30 : obj] : (p_r(i_a, Y29) & (?[Y31 : obj, Y32 : obj] : (p_r(Y29, Y31) & p_s(Y31, i_a) & p_r(Y29, Y32) & p_s(Y32, i_a) & (Y31 != Y32))) & p_r(i_a, Y30) & (?[Y33 : obj, Y34 : obj] : (p_r(Y30, Y33) & p_s(Y33, i_a) & p_r(Y30, Y34) & p_s(Y34, i_a) & (Y33 != Y34))) & (Y29 != Y30)))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
