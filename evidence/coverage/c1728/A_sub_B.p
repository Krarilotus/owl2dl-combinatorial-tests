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
tff(ax_1, axiom, (![X1 : obj] : ~(($true & (![Y2 : obj] : ~(p_r(X1, Y2) & p_r(i_a, Y2)))) & ((X1 = i_b))))).
tff(ax_2, axiom, (![X3 : obj] : (c_A(X3) <=> (((?[Y4 : obj] : (p_s(X3, Y4) & $true)) & (![Y5 : obj, Y6 : obj] : ((p_s(X3, Y5) & $true & p_s(X3, Y6) & $true) => ((Y5 = Y6))))) | $true)))).
tff(ax_3, axiom, (![X7 : obj] : ~(((?[Y8 : obj] : (p_s(X7, Y8) & $true)) & (![Y9 : obj, Y10 : obj] : ((p_s(X7, Y9) & $true & p_s(X7, Y10) & $true) => ((Y9 = Y10))))) & $true))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj] : (p_s(Y12, X11) => (![Y13 : obj, Y14 : obj] : ((p_s(X11, Y13) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, Y13) & c_A(Y15) & p_r(Y16, Y13) & c_A(Y16) & p_r(Y17, Y13) & c_A(Y17)) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & p_s(X11, Y14) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y14) & c_A(Y18) & p_r(Y19, Y14) & c_A(Y19) & p_r(Y20, Y14) & c_A(Y20)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) => ((Y13 = Y14))))))).
tff(ax_5, axiom, (![X21 : obj, Y22 : obj] : ($true => ($true & (![Y23 : obj] : ~(p_s(Y22, Y23) & (?[V24 : dat] : ($false & (dt_integer(V24) & dt_int_ge1(V24)))))))))).
tff(ax_6, axiom, (![X25 : obj, V26 : dat] : (dp_d(X25, V26) <=> $false))).
tff(ax_7, axiom, (![X27 : obj, Y28 : obj, Z29 : obj, W30 : dat] : ((named(X27) & named(Y28) & (p_r(i_b, X27) | $true) & (p_r(i_b, Y28) | $true) & named(Z29) & p_r(X27, Z29) & p_r(Y28, Z29) & dp_d(X27, W30) & dp_d(Y28, W30)) => (X27 = Y28)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
