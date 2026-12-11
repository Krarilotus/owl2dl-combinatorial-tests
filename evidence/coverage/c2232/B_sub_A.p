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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Y5 : obj] : ((p_s(X3, Y4) & p_s(X3, Y5)) => (Y4 = Y5)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_s(Y7, X6) => ~(p_s(X6, Y7))))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z22 : obj, W23 : dat] : ((named(X8) & named(Y9) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(Y10, X8) & (?[Y13 : obj] : ($false & p_r(i_a, Y13))) & p_r(Y11, X8) & (?[Y14 : obj] : ($false & p_r(i_a, Y14))) & p_r(Y12, X8) & (?[Y15 : obj] : ($false & p_r(i_a, Y15)))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y16, Y9) & (?[Y19 : obj] : ($false & p_r(i_a, Y19))) & p_r(Y17, Y9) & (?[Y20 : obj] : ($false & p_r(i_a, Y20))) & p_r(Y18, Y9) & (?[Y21 : obj] : ($false & p_r(i_a, Y21)))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & named(Z22) & p_r(X8, Z22) & p_r(Y9, Z22) & dp_d(X8, W23) & dp_d(Y9, W23)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj, W38 : dat] : ((named(X24) & named(Y25) & (?[Y26 : obj] : ($false & ((?[Y27 : obj, Y28 : obj] : (p_s(Y26, Y27) & $true & p_s(Y26, Y28) & $true & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y26, Y29) & $true & p_s(Y26, Y30) & $true & p_s(Y26, Y31) & $true) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))))) & (?[Y32 : obj] : ($false & ((?[Y33 : obj, Y34 : obj] : (p_s(Y32, Y33) & $true & p_s(Y32, Y34) & $true & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y32, Y35) & $true & p_s(Y32, Y36) & $true & p_s(Y32, Y37) & $true) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))))) & dp_d(X24, W38) & dp_d(Y25, W38)) => (X24 = Y25)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
