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
tff(ax_1, axiom, (![X1 : obj] : ~((![V2 : dat] : (dp_d(X1, V2) => dt_string(V2))) & $false))).
tff(ax_2, axiom, (![X3 : obj] : (c_B(X3) <=> (((?[V4 : dat] : (dp_d(X3, V4) & ((V4 = lit_int_1)))) & (![V5 : dat, V6 : dat] : ((dp_d(X3, V5) & ((V5 = lit_int_1)) & dp_d(X3, V6) & ((V6 = lit_int_1))) => ((V5 = V6))))) | p_s(i_b, X3))))).
tff(ax_3, axiom, (![X7 : obj] : ~(((?[V8 : dat] : (dp_d(X7, V8) & ((V8 = lit_int_1)))) & (![V9 : dat, V10 : dat] : ((dp_d(X7, V9) & ((V9 = lit_int_1)) & dp_d(X7, V10) & ((V10 = lit_int_1))) => ((V9 = V10))))) & p_s(i_b, X7)))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj] : (p_r(Y12, X11) => ((?[V13 : dat] : ($false & (~(((V13 = lit_int_1)))))) & (![V14 : dat, V15 : dat] : (($false & (~(((V14 = lit_int_1)))) & $false & (~(((V15 = lit_int_1))))) => ((V14 = V15)))))))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z30 : obj] : ((named(X16) & named(Y17) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(X16, Y18) & (![Y21 : obj] : ($true => dp_d(Y21, lit_int_1))) & p_r(X16, Y19) & (![Y22 : obj] : ($true => dp_d(Y22, lit_int_1))) & p_r(X16, Y20) & (![Y23 : obj] : ($true => dp_d(Y23, lit_int_1)))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y17, Y24) & (![Y27 : obj] : ($true => dp_d(Y27, lit_int_1))) & p_r(Y17, Y25) & (![Y28 : obj] : ($true => dp_d(Y28, lit_int_1))) & p_r(Y17, Y26) & (![Y29 : obj] : ($true => dp_d(Y29, lit_int_1)))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & named(Z30) & p_r(X16, Z30) & p_r(Y17, Z30)) => (X16 = Y17)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
