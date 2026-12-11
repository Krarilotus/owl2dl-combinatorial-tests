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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_s(X1, X2) & p_s(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => ((?[Y6 : obj, Y7 : obj] : (p_s(Y5, Y6) & (?[V8 : dat] : (dp_d(Y6, V8) & (dt_integer(V8) & dt_int_le0(V8)))) & p_s(Y5, Y7) & (?[V9 : dat] : (dp_d(Y7, V9) & (dt_integer(V9) & dt_int_le0(V9)))) & (Y6 != Y7))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y5, Y10) & (?[V13 : dat] : (dp_d(Y10, V13) & (dt_integer(V13) & dt_int_le0(V13)))) & p_s(Y5, Y11) & (?[V14 : dat] : (dp_d(Y11, V14) & (dt_integer(V14) & dt_int_le0(V14)))) & p_s(Y5, Y12) & (?[V15 : dat] : (dp_d(Y12, V15) & (dt_integer(V15) & dt_int_le0(V15))))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))))))).
tff(ax_3, axiom, (![X16 : obj, Y17 : obj] : (p_s(X16, Y17) => ~(p_s(Y17, X16))))).
tff(ax_4, axiom, (![X18 : obj, Y19 : obj, Z26 : obj, W27 : dat] : ((named(X18) & named(Y19) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, X18) & $true & p_s(Y21, X18) & $true & p_s(Y22, X18) & $true) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y19) & $true & p_s(Y24, Y19) & $true & p_s(Y25, Y19) & $true) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & named(Z26) & $true & $true & dp_d(X18, W27) & dp_d(Y19, W27)) => (X18 = Y19)))).
tff(ax_5, axiom, (![X28 : obj, Y29 : obj, Z34 : obj] : ((named(X28) & named(Y29) & (?[Y30 : obj] : (p_r(Y30, X28) & (?[V31 : dat] : ($false & (dt_integer(V31) & dt_int_ge1(V31)))))) & (?[Y32 : obj] : (p_r(Y32, Y29) & (?[V33 : dat] : ($false & (dt_integer(V33) & dt_int_ge1(V33)))))) & named(Z34) & p_r(X28, Z34) & p_r(Y29, Z34)) => (X28 = Y29)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
