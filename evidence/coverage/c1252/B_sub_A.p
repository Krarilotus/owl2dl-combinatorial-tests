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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ((![Y2 : obj] : (p_s(X1, Y2) => ((Y2 = i_a)))) | p_r(X1, X1))))).
tff(ax_2, axiom, (![X3 : obj] : ~((![Y4 : obj] : (p_s(X3, Y4) => ((Y4 = i_a)))) & p_r(X3, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ~(p_s(X5, Y6) & p_s(Y6, X5)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : ($true => ($true & (![Y9 : obj] : ~(p_s(Y9, Y8) & (?[Y10 : obj] : (p_r(Y10, Y9) & c_A(Y10))))))))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj] : (p_r(Y12, X11) => p_r(X11, Y12)))).
tff(ax_6, axiom, (![X13 : obj, V14 : dat, V15 : dat] : ((dp_d(X13, V14) & dp_d(X13, V15)) => (V14 = V15)))).
tff(ax_7, axiom, (![X16 : obj, Y17 : obj, W36 : dat] : ((named(X16) & named(Y17) & ((?[Y18 : obj] : (p_s(Y18, X16) & (?[Y19 : obj, Y20 : obj] : (p_s(Y18, Y19) & $false & p_s(Y18, Y20) & $false & (Y19 != Y20))))) & (![Y21 : obj, Y22 : obj] : ((p_s(Y21, X16) & (?[Y23 : obj, Y24 : obj] : (p_s(Y21, Y23) & $false & p_s(Y21, Y24) & $false & (Y23 != Y24))) & p_s(Y22, X16) & (?[Y25 : obj, Y26 : obj] : (p_s(Y22, Y25) & $false & p_s(Y22, Y26) & $false & (Y25 != Y26)))) => ((Y21 = Y22))))) & ((?[Y27 : obj] : (p_s(Y27, Y17) & (?[Y28 : obj, Y29 : obj] : (p_s(Y27, Y28) & $false & p_s(Y27, Y29) & $false & (Y28 != Y29))))) & (![Y30 : obj, Y31 : obj] : ((p_s(Y30, Y17) & (?[Y32 : obj, Y33 : obj] : (p_s(Y30, Y32) & $false & p_s(Y30, Y33) & $false & (Y32 != Y33))) & p_s(Y31, Y17) & (?[Y34 : obj, Y35 : obj] : (p_s(Y31, Y34) & $false & p_s(Y31, Y35) & $false & (Y34 != Y35)))) => ((Y30 = Y31))))) & dp_d(X16, W36) & dp_d(Y17, W36)) => (X16 = Y17)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
