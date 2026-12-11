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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => ($true & (![Y3 : obj] : ~(p_s(Y3, X1) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_s(Y4, Y3) & $false & p_s(Y5, Y3) & $false & p_s(Y6, Y3) & $false) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))))))).
tff(ax_2, axiom, (![X7 : obj, X8 : obj, Y9 : obj] : ((p_s(X7, Y9) & p_s(X8, Y9)) => (X7 = X8)))).
tff(ax_3, axiom, (![X10 : obj, V11 : dat] : ($false => $true))).
tff(ax_4, axiom, (![V12 : dat] : (dt_def_dt(V12) <=> (dt_integer(V12) & dt_string(V12))))).
tff(ax_5, axiom, (![X13 : obj, Y14 : obj, Z31 : obj, W32 : dat] : ((named(X13) & named(Y14) & (![Y15 : obj, Y16 : obj] : ((p_r(Y15, X13) & ((?[Y17 : obj] : (p_r(Y17, Y15) & c_B(Y17))) & (![Y18 : obj, Y19 : obj] : ((p_r(Y18, Y15) & c_B(Y18) & p_r(Y19, Y15) & c_B(Y19)) => ((Y18 = Y19))))) & p_r(Y16, X13) & ((?[Y20 : obj] : (p_r(Y20, Y16) & c_B(Y20))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y16) & c_B(Y21) & p_r(Y22, Y16) & c_B(Y22)) => ((Y21 = Y22)))))) => ((Y15 = Y16)))) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, Y14) & ((?[Y25 : obj] : (p_r(Y25, Y23) & c_B(Y25))) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, Y23) & c_B(Y26) & p_r(Y27, Y23) & c_B(Y27)) => ((Y26 = Y27))))) & p_r(Y24, Y14) & ((?[Y28 : obj] : (p_r(Y28, Y24) & c_B(Y28))) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y24) & c_B(Y29) & p_r(Y30, Y24) & c_B(Y30)) => ((Y29 = Y30)))))) => ((Y23 = Y24)))) & named(Z31) & p_r(Z31, X13) & p_r(Z31, Y14) & dp_d(X13, W32) & dp_d(Y14, W32)) => (X13 = Y14)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
