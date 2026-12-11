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
tff(ax_1, axiom, (![X1 : obj] : ~($false & (?[Y2 : obj] : (p_r(X1, Y2) & ((Y2 = i_a) | (Y2 = i_b))))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => ((?[Y5 : obj] : (p_s(Y5, Y4) & (?[Y6 : obj] : (p_r(Y6, Y5) & p_r(Y6, Y6))))) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, Y4) & (?[Y9 : obj] : (p_r(Y9, Y7) & p_r(Y9, Y9))) & p_s(Y8, Y4) & (?[Y10 : obj] : (p_r(Y10, Y8) & p_r(Y10, Y10)))) => ((Y7 = Y8)))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj] : ($true => ($true & (![Y13 : obj] : ~(p_s(Y13, Y12) & (![V14 : dat] : (dp_d(Y13, V14) => ((V14 = lit_int_0) | (V14 = lit_int_1)))))))))).
tff(ax_4, axiom, (![X15 : obj] : ~(p_s(X15, X15)))).
tff(ax_5, axiom, (![X16 : obj, V17 : dat] : ~(dp_d(X16, V17) & $false))).
tff(ax_6, axiom, (![X18 : obj, Y19 : obj, W32 : dat] : ((named(X18) & named(Y19) & (?[Y20 : obj, Y21 : obj] : (p_r(Y20, X18) & (![Y22 : obj, Y23 : obj] : ((p_r(Y20, Y22) & p_r(Y22, i_a) & p_r(Y20, Y23) & p_r(Y23, i_a)) => ((Y22 = Y23)))) & p_r(Y21, X18) & (![Y24 : obj, Y25 : obj] : ((p_r(Y21, Y24) & p_r(Y24, i_a) & p_r(Y21, Y25) & p_r(Y25, i_a)) => ((Y24 = Y25)))) & (Y20 != Y21))) & (?[Y26 : obj, Y27 : obj] : (p_r(Y26, Y19) & (![Y28 : obj, Y29 : obj] : ((p_r(Y26, Y28) & p_r(Y28, i_a) & p_r(Y26, Y29) & p_r(Y29, i_a)) => ((Y28 = Y29)))) & p_r(Y27, Y19) & (![Y30 : obj, Y31 : obj] : ((p_r(Y27, Y30) & p_r(Y30, i_a) & p_r(Y27, Y31) & p_r(Y31, i_a)) => ((Y30 = Y31)))) & (Y26 != Y27))) & dp_d(X18, W32) & dp_d(Y19, W32)) => (X18 = Y19)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
