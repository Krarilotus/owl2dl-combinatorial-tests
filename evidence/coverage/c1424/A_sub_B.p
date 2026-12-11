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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (((?[Y2 : obj] : (p_s(Y2, X1) & p_r(i_a, Y2))) & (![Y3 : obj, Y4 : obj] : ((p_s(Y3, X1) & p_r(i_a, Y3) & p_s(Y4, X1) & p_r(i_a, Y4)) => ((Y3 = Y4))))) | p_r(X1, X1))))).
tff(ax_2, axiom, (![X5 : obj] : ~(((?[Y6 : obj] : (p_s(Y6, X5) & p_r(i_a, Y6))) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, X5) & p_r(i_a, Y7) & p_s(Y8, X5) & p_r(i_a, Y8)) => ((Y7 = Y8))))) & p_r(X5, X5)))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_s(X9, Y10) <=> p_s(Y10, X9)))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj] : ($true => (c_B(Y12) & p_s(Y12, Y12))))).
tff(ax_5, axiom, (![X13 : obj, V14 : dat, V15 : dat] : ((dp_d(X13, V14) & dp_d(X13, V15)) => (V14 = V15)))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z26 : obj, W27 : dat] : ((named(X16) & named(Y17) & (?[Y18 : obj, Y19 : obj] : (p_s(Y18, X16) & (?[Y20 : obj] : (p_r(Y18, Y20) & p_r(Y20, i_a))) & p_s(Y19, X16) & (?[Y21 : obj] : (p_r(Y19, Y21) & p_r(Y21, i_a))) & (Y18 != Y19))) & (?[Y22 : obj, Y23 : obj] : (p_s(Y22, Y17) & (?[Y24 : obj] : (p_r(Y22, Y24) & p_r(Y24, i_a))) & p_s(Y23, Y17) & (?[Y25 : obj] : (p_r(Y23, Y25) & p_r(Y25, i_a))) & (Y22 != Y23))) & named(Z26) & p_s(X16, Z26) & p_s(Y17, Z26) & dp_d(X16, W27) & dp_d(Y17, W27)) => (X16 = Y17)))).
tff(ax_7, axiom, (![X28 : obj, Y29 : obj, Z34 : obj] : ((named(X28) & named(Y29) & (?[Y30 : obj] : (p_s(Y30, X28) & ($true & (![Y31 : obj] : ~(p_s(Y31, Y30) & dp_d(Y31, lit_int_1)))))) & (?[Y32 : obj] : (p_s(Y32, Y29) & ($true & (![Y33 : obj] : ~(p_s(Y33, Y32) & dp_d(Y33, lit_int_1)))))) & named(Z34) & p_s(Z34, X28) & p_s(Z34, Y29)) => (X28 = Y29)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
