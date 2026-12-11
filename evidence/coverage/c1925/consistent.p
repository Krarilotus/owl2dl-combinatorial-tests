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
tff(ax_1, axiom, (![X1 : obj] : ($true => ((?[Y2 : obj, Y3 : obj] : (p_s(Y2, X1) & $false & p_s(Y3, X1) & $false & (Y2 != Y3))) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_s(Y4, X1) & $false & p_s(Y5, X1) & $false & p_s(Y6, X1) & $false) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj, Y9 : obj] : ((p_s(X7, Y8) & p_s(X7, Y9)) => (Y8 = Y9)))).
tff(ax_3, axiom, (![X10 : obj, X11 : obj, Y12 : obj] : ((p_s(Y12, X10) & p_s(Y12, X11)) => (X10 = X11)))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj, W17 : dat] : ((named(X13) & named(Y14) & (![Y15 : obj] : ~(p_r(Y15, X13) & $true)) & (![Y16 : obj] : ~(p_r(Y16, Y14) & $true)) & dp_d(X13, W17) & dp_d(Y14, W17)) => (X13 = Y14)))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, Z36 : obj] : ((named(X18) & named(Y19) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, X18) & ((?[V22 : dat] : (dp_d(Y20, V22) & ((V22 = lit_int_0)))) & (![V23 : dat, V24 : dat] : ((dp_d(Y20, V23) & ((V23 = lit_int_0)) & dp_d(Y20, V24) & ((V24 = lit_int_0))) => ((V23 = V24))))) & p_s(Y21, X18) & ((?[V25 : dat] : (dp_d(Y21, V25) & ((V25 = lit_int_0)))) & (![V26 : dat, V27 : dat] : ((dp_d(Y21, V26) & ((V26 = lit_int_0)) & dp_d(Y21, V27) & ((V27 = lit_int_0))) => ((V26 = V27)))))) => ((Y20 = Y21)))) & (![Y28 : obj, Y29 : obj] : ((p_s(Y28, Y19) & ((?[V30 : dat] : (dp_d(Y28, V30) & ((V30 = lit_int_0)))) & (![V31 : dat, V32 : dat] : ((dp_d(Y28, V31) & ((V31 = lit_int_0)) & dp_d(Y28, V32) & ((V32 = lit_int_0))) => ((V31 = V32))))) & p_s(Y29, Y19) & ((?[V33 : dat] : (dp_d(Y29, V33) & ((V33 = lit_int_0)))) & (![V34 : dat, V35 : dat] : ((dp_d(Y29, V34) & ((V34 = lit_int_0)) & dp_d(Y29, V35) & ((V35 = lit_int_0))) => ((V34 = V35)))))) => ((Y28 = Y29)))) & named(Z36) & p_s(Z36, X18) & p_s(Z36, Y19)) => (X18 = Y19)))).
tff(ax_6, axiom, ~($false)).
