% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (($true & (![Y2 : obj] : ~(p_s(X1, Y2) & ((Y2 = i_a) | (Y2 = i_b))))) | $false)))).
tff(ax_2, axiom, (![X3 : obj] : ~(($true & (![Y4 : obj] : ~(p_s(X3, Y4) & ((Y4 = i_a) | (Y4 = i_b))))) & $false))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => ($true & (![Y7 : obj] : ~(p_r(Y7, Y6) & (~($true)))))))).
tff(ax_4, axiom, (![X8 : obj] : p_r(X8, X8))).
tff(ax_5, axiom, (![X9 : obj, V10 : dat] : ($false => (~(((V10 = lit_int_0))))))).
tff(ax_6, axiom, (![X11 : obj, Y12 : obj, Z31 : obj] : ((named(X11) & named(Y12) & ((?[Y13 : obj] : (p_r(Y13, X11) & (![Y14 : obj, Y15 : obj] : ((p_r(Y14, Y13) & $false & p_r(Y15, Y13) & $false) => ((Y14 = Y15)))))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, X11) & (![Y18 : obj, Y19 : obj] : ((p_r(Y18, Y16) & $false & p_r(Y19, Y16) & $false) => ((Y18 = Y19)))) & p_r(Y17, X11) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, Y17) & $false & p_r(Y21, Y17) & $false) => ((Y20 = Y21))))) => ((Y16 = Y17))))) & ((?[Y22 : obj] : (p_r(Y22, Y12) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, Y22) & $false & p_r(Y24, Y22) & $false) => ((Y23 = Y24)))))) & (![Y25 : obj, Y26 : obj] : ((p_r(Y25, Y12) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y25) & $false & p_r(Y28, Y25) & $false) => ((Y27 = Y28)))) & p_r(Y26, Y12) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y26) & $false & p_r(Y30, Y26) & $false) => ((Y29 = Y30))))) => ((Y25 = Y26))))) & named(Z31) & p_s(X11, Z31) & p_s(Y12, Z31)) => (X11 = Y12)))).
tff(ax_7, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
