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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj] : ~(p_s(X1, Y3) & (?[V4 : dat] : ($false & $true))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => ($true & (![Y7 : obj] : ~(p_r(Y7, Y6) & ((?[V8 : dat] : ($false & dt_integer(V8))) & (![V9 : dat, V10 : dat] : (($false & dt_integer(V9) & $false & dt_integer(V10)) => ((V9 = V10))))))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj, Z21 : obj, W22 : dat] : ((named(X11) & named(Y12) & (![Y13 : obj, Y14 : obj] : ((p_r(X11, Y13) & (?[Y15 : obj] : (p_r(Y15, Y13) & $true)) & p_r(X11, Y14) & (?[Y16 : obj] : (p_r(Y16, Y14) & $true))) => ((Y13 = Y14)))) & (![Y17 : obj, Y18 : obj] : ((p_r(Y12, Y17) & (?[Y19 : obj] : (p_r(Y19, Y17) & $true)) & p_r(Y12, Y18) & (?[Y20 : obj] : (p_r(Y20, Y18) & $true))) => ((Y17 = Y18)))) & named(Z21) & p_r(X11, Z21) & p_r(Y12, Z21) & dp_d(X11, W22) & dp_d(Y12, W22)) => (X11 = Y12)))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj, Z29 : obj, W30 : dat] : ((named(X23) & named(Y24) & (![Y25 : obj] : ~(p_s(Y25, X23) & (![V26 : dat] : ~($false & ((V26 = lit_int_0)))))) & (![Y27 : obj] : ~(p_s(Y27, Y24) & (![V28 : dat] : ~($false & ((V28 = lit_int_0)))))) & named(Z29) & p_s(X23, Z29) & p_s(Y24, Z29) & dp_d(X23, W30) & dp_d(Y24, W30)) => (X23 = Y24)))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z33 : obj, W34 : dat] : ((named(X31) & named(Y32) & (dp_d(X31, lit_int_1) & p_s(X31, i_b)) & (dp_d(Y32, lit_int_1) & p_s(Y32, i_b)) & named(Z33) & p_r(Z33, X31) & p_r(Z33, Y32) & dp_d(X31, W34) & dp_d(Y32, W34)) => (X31 = Y32)))).
tff(ax_6, axiom, $true).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
