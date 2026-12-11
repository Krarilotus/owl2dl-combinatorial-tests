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
tff(ax_1, axiom, (![X1 : obj] : ($true => (![Y2 : obj] : ~(p_s(Y2, X1) & p_r(Y2, i_b)))))).
tff(ax_2, axiom, (![X3 : obj] : (p_s(X3, X3) <=> (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_r(X3, Y4) & p_s(Y4, i_b) & p_r(X3, Y5) & p_s(Y5, i_b) & p_r(X3, Y6) & p_s(Y6, i_b)) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))))).
tff(ax_3, axiom, (![X7 : obj] : ~(dp_d(X7, lit_int_0) & ((?[Y8 : obj] : (p_r(Y8, X7) & ((Y8 = i_a)))) & (![Y9 : obj, Y10 : obj] : ((p_r(Y9, X7) & ((Y9 = i_a)) & p_r(Y10, X7) & ((Y10 = i_a))) => ((Y9 = Y10)))))))).
tff(ax_4, axiom, (![X11 : obj] : (c_A(X11) <=> (c_A(X11) | (?[V12 : dat, V13 : dat] : (dp_d(X11, V12) & $true & dp_d(X11, V13) & $true & (V12 != V13))))))).
tff(ax_5, axiom, (![X14 : obj] : ~(c_A(X14) & (?[V15 : dat, V16 : dat] : (dp_d(X14, V15) & $true & dp_d(X14, V16) & $true & (V15 != V16)))))).
tff(ax_6, axiom, (![X17 : obj] : p_s(X17, X17))).
tff(ax_7, axiom, (![X18 : obj, Y19 : obj, W32 : dat] : ((named(X18) & named(Y19) & (?[Y20 : obj, Y21 : obj] : (p_r(Y20, X18) & (![Y22 : obj, Y23 : obj] : ((p_s(Y22, Y20) & p_s(Y22, i_a) & p_s(Y23, Y20) & p_s(Y23, i_a)) => ((Y22 = Y23)))) & p_r(Y21, X18) & (![Y24 : obj, Y25 : obj] : ((p_s(Y24, Y21) & p_s(Y24, i_a) & p_s(Y25, Y21) & p_s(Y25, i_a)) => ((Y24 = Y25)))) & (Y20 != Y21))) & (?[Y26 : obj, Y27 : obj] : (p_r(Y26, Y19) & (![Y28 : obj, Y29 : obj] : ((p_s(Y28, Y26) & p_s(Y28, i_a) & p_s(Y29, Y26) & p_s(Y29, i_a)) => ((Y28 = Y29)))) & p_r(Y27, Y19) & (![Y30 : obj, Y31 : obj] : ((p_s(Y30, Y27) & p_s(Y30, i_a) & p_s(Y31, Y27) & p_s(Y31, i_a)) => ((Y30 = Y31)))) & (Y26 != Y27))) & dp_d(X18, W32) & dp_d(Y19, W32)) => (X18 = Y19)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
