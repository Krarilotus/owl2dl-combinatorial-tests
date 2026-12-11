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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ((?[Y3 : obj] : (p_r(X1, Y3) & (![Y4 : obj] : ~(p_s(Y4, Y3) & $false)))) & (![Y5 : obj, Y6 : obj] : ((p_r(X1, Y5) & (![Y7 : obj] : ~(p_s(Y7, Y5) & $false)) & p_r(X1, Y6) & (![Y8 : obj] : ~(p_s(Y8, Y6) & $false))) => ((Y5 = Y6)))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => $true))).
tff(ax_3, axiom, (![X11 : obj, V12 : dat] : ~(dp_d(X11, V12) & $false))).
tff(ax_4, axiom, (![V13 : dat] : (dt_def_dt(V13) <=> (((V13 = lit_int_1)) | dt_integer(V13))))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, W40 : dat] : ((named(X14) & named(Y15) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y16, X14) & (![V19 : dat, V20 : dat, V21 : dat] : ((dp_d(Y16, V19) & $true & dp_d(Y16, V20) & $true & dp_d(Y16, V21) & $true) => ((V19 = V20) | (V19 = V21) | (V20 = V21)))) & p_r(Y17, X14) & (![V22 : dat, V23 : dat, V24 : dat] : ((dp_d(Y17, V22) & $true & dp_d(Y17, V23) & $true & dp_d(Y17, V24) & $true) => ((V22 = V23) | (V22 = V24) | (V23 = V24)))) & p_r(Y18, X14) & (![V25 : dat, V26 : dat, V27 : dat] : ((dp_d(Y18, V25) & $true & dp_d(Y18, V26) & $true & dp_d(Y18, V27) & $true) => ((V25 = V26) | (V25 = V27) | (V26 = V27))))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y28, Y15) & (![V31 : dat, V32 : dat, V33 : dat] : ((dp_d(Y28, V31) & $true & dp_d(Y28, V32) & $true & dp_d(Y28, V33) & $true) => ((V31 = V32) | (V31 = V33) | (V32 = V33)))) & p_r(Y29, Y15) & (![V34 : dat, V35 : dat, V36 : dat] : ((dp_d(Y29, V34) & $true & dp_d(Y29, V35) & $true & dp_d(Y29, V36) & $true) => ((V34 = V35) | (V34 = V36) | (V35 = V36)))) & p_r(Y30, Y15) & (![V37 : dat, V38 : dat, V39 : dat] : ((dp_d(Y30, V37) & $true & dp_d(Y30, V38) & $true & dp_d(Y30, V39) & $true) => ((V37 = V38) | (V37 = V39) | (V38 = V39))))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & dp_d(X14, W40) & dp_d(Y15, W40)) => (X14 = Y15)))).
tff(ax_6, axiom, $false).
