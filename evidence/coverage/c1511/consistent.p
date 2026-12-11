% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true <=> $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => ((?[Y5 : obj, Y6 : obj] : (p_r(Y4, Y5) & (![Y7 : obj, Y8 : obj] : ((p_r(Y5, Y7) & $true & p_r(Y5, Y8) & $true) => ((Y7 = Y8)))) & p_r(Y4, Y6) & (![Y9 : obj, Y10 : obj] : ((p_r(Y6, Y9) & $true & p_r(Y6, Y10) & $true) => ((Y9 = Y10)))) & (Y5 != Y6))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y4, Y11) & (![Y14 : obj, Y15 : obj] : ((p_r(Y11, Y14) & $true & p_r(Y11, Y15) & $true) => ((Y14 = Y15)))) & p_r(Y4, Y12) & (![Y16 : obj, Y17 : obj] : ((p_r(Y12, Y16) & $true & p_r(Y12, Y17) & $true) => ((Y16 = Y17)))) & p_r(Y4, Y13) & (![Y18 : obj, Y19 : obj] : ((p_r(Y13, Y18) & $true & p_r(Y13, Y19) & $true) => ((Y18 = Y19))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
tff(ax_3, axiom, (![X20 : obj, Y21 : obj, Z22 : obj] : (($false & $false) => $false))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj, Z31 : obj, W32 : dat] : ((named(X23) & named(Y24) & (?[Y25 : obj] : ($false & (![Y26 : obj, Y27 : obj] : ((p_s(Y25, Y26) & p_s(i_b, Y26) & p_s(Y25, Y27) & p_s(i_b, Y27)) => ((Y26 = Y27)))))) & (?[Y28 : obj] : ($false & (![Y29 : obj, Y30 : obj] : ((p_s(Y28, Y29) & p_s(i_b, Y29) & p_s(Y28, Y30) & p_s(i_b, Y30)) => ((Y29 = Y30)))))) & named(Z31) & p_r(Z31, X23) & p_r(Z31, Y24) & dp_d(X23, W32) & dp_d(Y24, W32)) => (X23 = Y24)))).
tff(ax_5, axiom, (![X33 : obj, Y34 : obj, Z39 : obj, W40 : dat] : ((named(X33) & named(Y34) & (?[Y35 : obj] : (p_s(Y35, X33) & (![V36 : dat] : ~(dp_d(Y35, V36) & ((V36 = lit_int_0)))))) & (?[Y37 : obj] : (p_s(Y37, Y34) & (![V38 : dat] : ~(dp_d(Y37, V38) & ((V38 = lit_int_0)))))) & named(Z39) & p_s(X33, Z39) & p_s(Y34, Z39) & dp_d(X33, W40) & dp_d(Y34, W40)) => (X33 = Y34)))).
tff(ax_6, axiom, dp_d(i_a, lit_int_1)).
