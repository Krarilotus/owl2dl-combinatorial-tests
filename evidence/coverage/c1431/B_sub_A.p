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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((~(p_r(i_b, X1))) | p_s(X1, i_a))))).
tff(ax_2, axiom, (![X2 : obj] : ~((~(p_r(i_b, X2))) & p_s(X2, i_a)))).
tff(ax_3, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) <=> p_r(Y4, X3)))).
tff(ax_4, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) <=> $false))).
tff(ax_5, axiom, (![X7 : obj, Y8 : obj] : ($false => ($false & $false)))).
tff(ax_6, axiom, (![X9 : obj, Y10 : obj] : ($false => (dp_d(Y10, lit_int_0) & ((Y10 = i_b)))))).
tff(ax_7, axiom, (![X11 : obj, Y12 : obj, Z33 : obj, W34 : dat] : ((named(X11) & named(Y12) & ((?[Y13 : obj, Y14 : obj] : (p_r(X11, Y13) & (![V15 : dat] : ~($false & dt_string(V15))) & p_r(X11, Y14) & (![V16 : dat] : ~($false & dt_string(V16))) & (Y13 != Y14))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(X11, Y17) & (![V20 : dat] : ~($false & dt_string(V20))) & p_r(X11, Y18) & (![V21 : dat] : ~($false & dt_string(V21))) & p_r(X11, Y19) & (![V22 : dat] : ~($false & dt_string(V22)))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & ((?[Y23 : obj, Y24 : obj] : (p_r(Y12, Y23) & (![V25 : dat] : ~($false & dt_string(V25))) & p_r(Y12, Y24) & (![V26 : dat] : ~($false & dt_string(V26))) & (Y23 != Y24))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y12, Y27) & (![V30 : dat] : ~($false & dt_string(V30))) & p_r(Y12, Y28) & (![V31 : dat] : ~($false & dt_string(V31))) & p_r(Y12, Y29) & (![V32 : dat] : ~($false & dt_string(V32)))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & named(Z33) & p_r(X11, Z33) & p_r(Y12, Z33) & dp_d(X11, W34) & dp_d(Y12, W34)) => (X11 = Y12)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
