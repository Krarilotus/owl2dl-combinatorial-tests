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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (p_r(i_a, X3) & $false)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => (![Y7 : obj] : (p_r(Y6, Y7) => (?[V8 : dat] : (dp_d(Y7, V8) & ((V8 = lit_int_0) | (V8 = lit_int_1))))))))).
tff(ax_4, axiom, (![V9 : dat] : (dt_def_dt(V9) <=> (((V9 = lit_int_1)) & dt_integer(V9))))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z24 : obj] : ((named(X10) & named(Y11) & (![Y12 : obj] : ($false => ((?[Y13 : obj, Y14 : obj] : (p_s(Y13, Y12) & p_r(i_a, Y13) & p_s(Y14, Y12) & p_r(i_a, Y14) & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, Y12) & p_r(i_a, Y15) & p_s(Y16, Y12) & p_r(i_a, Y16) & p_s(Y17, Y12) & p_r(i_a, Y17)) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))))) & (![Y18 : obj] : ($false => ((?[Y19 : obj, Y20 : obj] : (p_s(Y19, Y18) & p_r(i_a, Y19) & p_s(Y20, Y18) & p_r(i_a, Y20) & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, Y18) & p_r(i_a, Y21) & p_s(Y22, Y18) & p_r(i_a, Y22) & p_s(Y23, Y18) & p_r(i_a, Y23)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))))) & named(Z24) & p_s(X10, Z24) & p_s(Y11, Z24)) => (X10 = Y11)))).
tff(ax_6, axiom, (![X25 : obj, Y26 : obj, Z29 : obj, W30 : dat] : ((named(X25) & named(Y26) & (![Y27 : obj] : ($true => $true)) & (![Y28 : obj] : ($true => $true)) & named(Z29) & p_s(Z29, X25) & p_s(Z29, Y26) & dp_d(X25, W30) & dp_d(Y26, W30)) => (X25 = Y26)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
