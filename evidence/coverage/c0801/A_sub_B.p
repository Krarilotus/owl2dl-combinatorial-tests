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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_s(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : ~(dp_d(X3, V4) & $false))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z13 : obj, W14 : dat] : ((named(X5) & named(Y6) & (?[Y7 : obj] : (p_r(Y7, X5) & (?[Y8 : obj, Y9 : obj] : (p_s(Y8, Y7) & c_A(Y8) & p_s(Y9, Y7) & c_A(Y9) & (Y8 != Y9))))) & (?[Y10 : obj] : (p_r(Y10, Y6) & (?[Y11 : obj, Y12 : obj] : (p_s(Y11, Y10) & c_A(Y11) & p_s(Y12, Y10) & c_A(Y12) & (Y11 != Y12))))) & named(Z13) & $true & $true & dp_d(X5, W14) & dp_d(Y6, W14)) => (X5 = Y6)))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj, Z29 : obj, W30 : dat] : ((named(X15) & named(Y16) & ((?[Y17 : obj] : (p_s(X15, Y17) & (![Y18 : obj] : ~(p_s(Y17, Y18) & $true)))) & (![Y19 : obj, Y20 : obj] : ((p_s(X15, Y19) & (![Y21 : obj] : ~(p_s(Y19, Y21) & $true)) & p_s(X15, Y20) & (![Y22 : obj] : ~(p_s(Y20, Y22) & $true))) => ((Y19 = Y20))))) & ((?[Y23 : obj] : (p_s(Y16, Y23) & (![Y24 : obj] : ~(p_s(Y23, Y24) & $true)))) & (![Y25 : obj, Y26 : obj] : ((p_s(Y16, Y25) & (![Y27 : obj] : ~(p_s(Y25, Y27) & $true)) & p_s(Y16, Y26) & (![Y28 : obj] : ~(p_s(Y26, Y28) & $true))) => ((Y25 = Y26))))) & named(Z29) & p_s(X15, Z29) & p_s(Y16, Z29) & dp_d(X15, W30) & dp_d(Y16, W30)) => (X15 = Y16)))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z37 : obj] : ((named(X31) & named(Y32) & (?[Y33 : obj] : (p_r(X31, Y33) & (![Y34 : obj] : ($true => dp_d(Y34, lit_int_0))))) & (?[Y35 : obj] : (p_r(Y32, Y35) & (![Y36 : obj] : ($true => dp_d(Y36, lit_int_0))))) & named(Z37) & p_s(X31, Z37) & p_s(Y32, Z37)) => (X31 = Y32)))).
tff(ax_6, axiom, p_s(i_a, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
