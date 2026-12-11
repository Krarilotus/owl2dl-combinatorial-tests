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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((?[V2 : dat] : ($false & ((V2 = lit_int_1)))) | p_s(X1, X1))))).
tff(ax_2, axiom, (![X3 : obj] : ~((?[V4 : dat] : ($false & ((V4 = lit_int_1)))) & p_s(X3, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) <=> p_s(X5, Y6)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => (![Y9 : obj] : ($false => (![V10 : dat] : (dp_d(Y9, V10) => ((V10 = lit_int_0))))))))).
tff(ax_5, axiom, (![X11 : obj, V12 : dat] : ($false => $true))).
tff(ax_6, axiom, (![X13 : obj, Y14 : obj, Z35 : obj, W36 : dat] : ((named(X13) & named(Y14) & ((?[Y15 : obj, Y16 : obj] : (p_s(Y15, X13) & (?[V17 : dat] : ($false & ((V17 = lit_int_0) | (V17 = lit_int_1)))) & p_s(Y16, X13) & (?[V18 : dat] : ($false & ((V18 = lit_int_0) | (V18 = lit_int_1)))) & (Y15 != Y16))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y19, X13) & (?[V22 : dat] : ($false & ((V22 = lit_int_0) | (V22 = lit_int_1)))) & p_s(Y20, X13) & (?[V23 : dat] : ($false & ((V23 = lit_int_0) | (V23 = lit_int_1)))) & p_s(Y21, X13) & (?[V24 : dat] : ($false & ((V24 = lit_int_0) | (V24 = lit_int_1))))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y25, Y14) & (?[V27 : dat] : ($false & ((V27 = lit_int_0) | (V27 = lit_int_1)))) & p_s(Y26, Y14) & (?[V28 : dat] : ($false & ((V28 = lit_int_0) | (V28 = lit_int_1)))) & (Y25 != Y26))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y29, Y14) & (?[V32 : dat] : ($false & ((V32 = lit_int_0) | (V32 = lit_int_1)))) & p_s(Y30, Y14) & (?[V33 : dat] : ($false & ((V33 = lit_int_0) | (V33 = lit_int_1)))) & p_s(Y31, Y14) & (?[V34 : dat] : ($false & ((V34 = lit_int_0) | (V34 = lit_int_1))))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) & named(Z35) & p_r(Z35, X13) & p_r(Z35, Y14) & dp_d(X13, W36) & dp_d(Y14, W36)) => (X13 = Y14)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
