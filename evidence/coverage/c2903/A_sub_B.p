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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, X4 : obj, Y5 : obj] : ((p_s(Y5, X3) & p_s(Y5, X4)) => (X3 = X4)))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : ~(dp_d(X6, V7) & $false))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z14 : obj, W15 : dat] : ((named(X8) & named(Y9) & (![Y10 : obj] : ~(p_s(X8, Y10) & (?[Y11 : obj] : (p_r(Y11, Y10) & $true)))) & (![Y12 : obj] : ~(p_s(Y9, Y12) & (?[Y13 : obj] : (p_r(Y13, Y12) & $true)))) & named(Z14) & p_r(Z14, X8) & p_r(Z14, Y9) & dp_d(X8, W15) & dp_d(Y9, W15)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, W24 : dat] : ((named(X16) & named(Y17) & (![Y18 : obj] : ~(p_s(Y18, X16) & (?[Y19 : obj, Y20 : obj] : (p_r(Y19, Y18) & p_r(i_a, Y19) & p_r(Y20, Y18) & p_r(i_a, Y20) & (Y19 != Y20))))) & (![Y21 : obj] : ~(p_s(Y21, Y17) & (?[Y22 : obj, Y23 : obj] : (p_r(Y22, Y21) & p_r(i_a, Y22) & p_r(Y23, Y21) & p_r(i_a, Y23) & (Y22 != Y23))))) & dp_d(X16, W24) & dp_d(Y17, W24)) => (X16 = Y17)))).
tff(ax_6, axiom, (![X25 : obj, Y26 : obj, Z35 : obj, W36 : dat] : ((named(X25) & named(Y26) & ($true & (![Y27 : obj] : ~(p_s(Y27, X25) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y27) & p_s(Y28, i_a) & p_s(Y29, Y27) & p_s(Y29, i_a) & p_s(Y30, Y27) & p_s(Y30, i_a)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))))) & ($true & (![Y31 : obj] : ~(p_s(Y31, Y26) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y32, Y31) & p_s(Y32, i_a) & p_s(Y33, Y31) & p_s(Y33, i_a) & p_s(Y34, Y31) & p_s(Y34, i_a)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))))) & named(Z35) & p_s(X25, Z35) & p_s(Y26, Z35) & dp_d(X25, W36) & dp_d(Y26, W36)) => (X25 = Y26)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
