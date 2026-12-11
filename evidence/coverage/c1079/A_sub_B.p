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
tff(ax_1, axiom, (![X1 : obj] : (dp_d(X1, lit_int_0) <=> (?[V2 : dat] : ($false & (dt_integer(V2) & dt_int_le0(V2))))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => ((?[Y5 : obj] : (p_r(Y5, X3) & (![Y6 : obj] : ($false => c_B(Y6))))) & (![Y7 : obj, Y8 : obj] : ((p_r(Y7, X3) & (![Y9 : obj] : ($false => c_B(Y9))) & p_r(Y8, X3) & (![Y10 : obj] : ($false => c_B(Y10)))) => ((Y7 = Y8)))))))).
tff(ax_3, axiom, (![X11 : obj, V12 : dat] : (dp_d(X11, V12) => ((?[Y13 : obj, Y14 : obj] : (p_s(X11, Y13) & (?[Y15 : obj] : (p_s(Y15, Y13) & p_s(i_a, Y15))) & p_s(X11, Y14) & (?[Y16 : obj] : (p_s(Y16, Y14) & p_s(i_a, Y16))) & (Y13 != Y14))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(X11, Y17) & (?[Y20 : obj] : (p_s(Y20, Y17) & p_s(i_a, Y20))) & p_s(X11, Y18) & (?[Y21 : obj] : (p_s(Y21, Y18) & p_s(i_a, Y21))) & p_s(X11, Y19) & (?[Y22 : obj] : (p_s(Y22, Y19) & p_s(i_a, Y22)))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
tff(ax_4, axiom, (![V23 : dat] : (dt_def_dt(V23) <=> (((V23 = lit_int_1)) & dt_string(V23))))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj, Z32 : obj] : ((named(X24) & named(Y25) & (![Y26 : obj] : ($true => (![V27 : dat, V28 : dat] : (($false & (dt_integer(V27) & dt_int_le0(V27)) & $false & (dt_integer(V28) & dt_int_le0(V28))) => ((V27 = V28)))))) & (![Y29 : obj] : ($true => (![V30 : dat, V31 : dat] : (($false & (dt_integer(V30) & dt_int_le0(V30)) & $false & (dt_integer(V31) & dt_int_le0(V31))) => ((V30 = V31)))))) & named(Z32) & p_s(Z32, X24) & p_s(Z32, Y25)) => (X24 = Y25)))).
tff(ax_6, axiom, ~(p_r(i_b, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
