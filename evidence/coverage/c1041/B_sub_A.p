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
tff(ax_1, axiom, (![X1 : obj] : ($false <=> ($true & (![Y2 : obj] : ~(p_r(Y2, X1) & $true)))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => $true))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Y7 : obj] : ((p_r(X5, Y6) & p_r(X5, Y7)) => (Y6 = Y7)))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z40 : obj, W41 : dat] : ((named(X8) & named(Y9) & ((?[Y10 : obj, Y11 : obj] : (p_s(X8, Y10) & (![Y12 : obj, Y13 : obj] : ((p_r(Y12, Y10) & p_s(i_a, Y12) & p_r(Y13, Y10) & p_s(i_a, Y13)) => ((Y12 = Y13)))) & p_s(X8, Y11) & (![Y14 : obj, Y15 : obj] : ((p_r(Y14, Y11) & p_s(i_a, Y14) & p_r(Y15, Y11) & p_s(i_a, Y15)) => ((Y14 = Y15)))) & (Y10 != Y11))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(X8, Y16) & (![Y19 : obj, Y20 : obj] : ((p_r(Y19, Y16) & p_s(i_a, Y19) & p_r(Y20, Y16) & p_s(i_a, Y20)) => ((Y19 = Y20)))) & p_s(X8, Y17) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y17) & p_s(i_a, Y21) & p_r(Y22, Y17) & p_s(i_a, Y22)) => ((Y21 = Y22)))) & p_s(X8, Y18) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, Y18) & p_s(i_a, Y23) & p_r(Y24, Y18) & p_s(i_a, Y24)) => ((Y23 = Y24))))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y9, Y25) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y25) & p_s(i_a, Y27) & p_r(Y28, Y25) & p_s(i_a, Y28)) => ((Y27 = Y28)))) & p_s(Y9, Y26) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y26) & p_s(i_a, Y29) & p_r(Y30, Y26) & p_s(i_a, Y30)) => ((Y29 = Y30)))) & (Y25 != Y26))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y9, Y31) & (![Y34 : obj, Y35 : obj] : ((p_r(Y34, Y31) & p_s(i_a, Y34) & p_r(Y35, Y31) & p_s(i_a, Y35)) => ((Y34 = Y35)))) & p_s(Y9, Y32) & (![Y36 : obj, Y37 : obj] : ((p_r(Y36, Y32) & p_s(i_a, Y36) & p_r(Y37, Y32) & p_s(i_a, Y37)) => ((Y36 = Y37)))) & p_s(Y9, Y33) & (![Y38 : obj, Y39 : obj] : ((p_r(Y38, Y33) & p_s(i_a, Y38) & p_r(Y39, Y33) & p_s(i_a, Y39)) => ((Y38 = Y39))))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & named(Z40) & $true & $true & dp_d(X8, W41) & dp_d(Y9, W41)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X42 : obj, Y43 : obj, Z48 : obj] : ((named(X42) & named(Y43) & (?[Y44 : obj] : (p_r(X42, Y44) & ($true & (![V45 : dat] : ~($false & $true))))) & (?[Y46 : obj] : (p_r(Y43, Y46) & ($true & (![V47 : dat] : ~($false & $true))))) & named(Z48) & p_r(X42, Z48) & p_r(Y43, Z48)) => (X42 = Y43)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
