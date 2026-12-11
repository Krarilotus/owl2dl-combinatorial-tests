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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => ((?[Y3 : obj] : (p_r(Y3, X1) & (?[Y4 : obj] : (p_s(Y4, Y3) & p_s(Y4, Y4))))) & (![Y5 : obj, Y6 : obj] : ((p_r(Y5, X1) & (?[Y7 : obj] : (p_s(Y7, Y5) & p_s(Y7, Y7))) & p_r(Y6, X1) & (?[Y8 : obj] : (p_s(Y8, Y6) & p_s(Y8, Y8)))) => ((Y5 = Y6)))))))).
tff(ax_2, axiom, (![X9 : obj, V10 : dat] : ~(dp_d(X9, V10) & $false))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj, W21 : dat] : ((named(X11) & named(Y12) & (![Y13 : obj] : ~(p_r(Y13, X11) & ((?[Y14 : obj] : (p_s(Y14, Y13) & p_r(i_b, Y14))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, Y13) & p_r(i_b, Y15) & p_s(Y16, Y13) & p_r(i_b, Y16)) => ((Y15 = Y16))))))) & (![Y17 : obj] : ~(p_r(Y17, Y12) & ((?[Y18 : obj] : (p_s(Y18, Y17) & p_r(i_b, Y18))) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y17) & p_r(i_b, Y19) & p_s(Y20, Y17) & p_r(i_b, Y20)) => ((Y19 = Y20))))))) & dp_d(X11, W21) & dp_d(Y12, W21)) => (X11 = Y12)))).
tff(ax_4, axiom, (![X22 : obj, Y23 : obj, Z36 : obj, W37 : dat] : ((named(X22) & named(Y23) & (![Y24 : obj] : ($false => ((?[V25 : dat, V26 : dat] : (dp_d(Y24, V25) & dt_string(V25) & dp_d(Y24, V26) & dt_string(V26) & (V25 != V26))) & (![V27 : dat, V28 : dat, V29 : dat] : ((dp_d(Y24, V27) & dt_string(V27) & dp_d(Y24, V28) & dt_string(V28) & dp_d(Y24, V29) & dt_string(V29)) => ((V27 = V28) | (V27 = V29) | (V28 = V29))))))) & (![Y30 : obj] : ($false => ((?[V31 : dat, V32 : dat] : (dp_d(Y30, V31) & dt_string(V31) & dp_d(Y30, V32) & dt_string(V32) & (V31 != V32))) & (![V33 : dat, V34 : dat, V35 : dat] : ((dp_d(Y30, V33) & dt_string(V33) & dp_d(Y30, V34) & dt_string(V34) & dp_d(Y30, V35) & dt_string(V35)) => ((V33 = V34) | (V33 = V35) | (V34 = V35))))))) & named(Z36) & p_r(X22, Z36) & p_r(Y23, Z36) & dp_d(X22, W37) & dp_d(Y23, W37)) => (X22 = Y23)))).
tff(ax_5, axiom, ~(dp_d(i_b, lit_int_1))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
