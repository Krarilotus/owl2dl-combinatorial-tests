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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((?[V2 : dat] : ($false & dt_string(V2))) | p_s(X1, X1))))).
tff(ax_2, axiom, (![X3 : obj] : ~((?[V4 : dat] : ($false & dt_string(V4))) & p_s(X3, X3)))).
tff(ax_3, axiom, (![X5 : obj, X6 : obj, X7 : obj] : ((p_s(X5, X6) & p_s(X6, X7)) => $true))).
tff(ax_4, axiom, (![X8 : obj, X9 : obj, Y10 : obj] : ((p_s(X8, Y10) & p_s(X9, Y10)) => (X8 = X9)))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj, Z13 : obj] : ((named(X11) & named(Y12) & $true & $true & named(Z13) & $true & $true) => (X11 = Y12)))).
tff(ax_6, axiom, (![X14 : obj, Y15 : obj, Z20 : obj, W21 : dat] : ((named(X14) & named(Y15) & ($true & (![Y16 : obj] : ~(p_s(Y16, X14) & (?[V17 : dat] : ($false & dt_string(V17)))))) & ($true & (![Y18 : obj] : ~(p_s(Y18, Y15) & (?[V19 : dat] : ($false & dt_string(V19)))))) & named(Z20) & p_r(Z20, X14) & p_r(Z20, Y15) & dp_d(X14, W21) & dp_d(Y15, W21)) => (X14 = Y15)))).
tff(ax_7, axiom, (![X22 : obj, Y23 : obj, Z54 : obj, W55 : dat] : ((named(X22) & named(Y23) & ((?[Y24 : obj, Y25 : obj] : (p_r(Y24, X22) & (![V26 : dat, V27 : dat] : (($false & ((V26 = lit_int_1)) & $false & ((V27 = lit_int_1))) => ((V26 = V27)))) & p_r(Y25, X22) & (![V28 : dat, V29 : dat] : (($false & ((V28 = lit_int_1)) & $false & ((V29 = lit_int_1))) => ((V28 = V29)))) & (Y24 != Y25))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, X22) & (![V33 : dat, V34 : dat] : (($false & ((V33 = lit_int_1)) & $false & ((V34 = lit_int_1))) => ((V33 = V34)))) & p_r(Y31, X22) & (![V35 : dat, V36 : dat] : (($false & ((V35 = lit_int_1)) & $false & ((V36 = lit_int_1))) => ((V35 = V36)))) & p_r(Y32, X22) & (![V37 : dat, V38 : dat] : (($false & ((V37 = lit_int_1)) & $false & ((V38 = lit_int_1))) => ((V37 = V38))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & ((?[Y39 : obj, Y40 : obj] : (p_r(Y39, Y23) & (![V41 : dat, V42 : dat] : (($false & ((V41 = lit_int_1)) & $false & ((V42 = lit_int_1))) => ((V41 = V42)))) & p_r(Y40, Y23) & (![V43 : dat, V44 : dat] : (($false & ((V43 = lit_int_1)) & $false & ((V44 = lit_int_1))) => ((V43 = V44)))) & (Y39 != Y40))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_r(Y45, Y23) & (![V48 : dat, V49 : dat] : (($false & ((V48 = lit_int_1)) & $false & ((V49 = lit_int_1))) => ((V48 = V49)))) & p_r(Y46, Y23) & (![V50 : dat, V51 : dat] : (($false & ((V50 = lit_int_1)) & $false & ((V51 = lit_int_1))) => ((V50 = V51)))) & p_r(Y47, Y23) & (![V52 : dat, V53 : dat] : (($false & ((V52 = lit_int_1)) & $false & ((V53 = lit_int_1))) => ((V52 = V53))))) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47))))) & named(Z54) & p_r(Z54, X22) & p_r(Z54, Y23) & dp_d(X22, W55) & dp_d(Y23, W55)) => (X22 = Y23)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
