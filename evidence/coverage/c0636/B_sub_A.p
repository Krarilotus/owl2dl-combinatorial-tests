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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (((X1 = i_a)) & $true)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => (?[Y5 : obj] : (p_s(Y4, Y5) & $true))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z8 : obj] : ((p_r(Y7, X6) & p_r(Z8, Y7)) => p_r(Z8, X6)))).
tff(ax_4, axiom, (![X9 : obj, V10 : dat] : ($false => (((V10 = lit_int_0)) & (dt_integer(V10) & dt_int_le0(V10)))))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj, Z33 : obj, W34 : dat] : ((named(X11) & named(Y12) & ((?[Y13 : obj, Y14 : obj] : (p_s(X11, Y13) & (?[Y15 : obj] : (p_s(Y15, Y13) & p_s(Y15, Y15))) & p_s(X11, Y14) & (?[Y16 : obj] : (p_s(Y16, Y14) & p_s(Y16, Y16))) & (Y13 != Y14))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(X11, Y17) & (?[Y20 : obj] : (p_s(Y20, Y17) & p_s(Y20, Y20))) & p_s(X11, Y18) & (?[Y21 : obj] : (p_s(Y21, Y18) & p_s(Y21, Y21))) & p_s(X11, Y19) & (?[Y22 : obj] : (p_s(Y22, Y19) & p_s(Y22, Y22)))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & ((?[Y23 : obj, Y24 : obj] : (p_s(Y12, Y23) & (?[Y25 : obj] : (p_s(Y25, Y23) & p_s(Y25, Y25))) & p_s(Y12, Y24) & (?[Y26 : obj] : (p_s(Y26, Y24) & p_s(Y26, Y26))) & (Y23 != Y24))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y12, Y27) & (?[Y30 : obj] : (p_s(Y30, Y27) & p_s(Y30, Y30))) & p_s(Y12, Y28) & (?[Y31 : obj] : (p_s(Y31, Y28) & p_s(Y31, Y31))) & p_s(Y12, Y29) & (?[Y32 : obj] : (p_s(Y32, Y29) & p_s(Y32, Y32)))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & named(Z33) & p_s(Z33, X11) & p_s(Z33, Y12) & dp_d(X11, W34) & dp_d(Y12, W34)) => (X11 = Y12)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
