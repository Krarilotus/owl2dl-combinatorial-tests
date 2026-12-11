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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X2, X1) & p_r(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($true => $true))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : (dp_d(X6, V7) => $true))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z34 : obj, W35 : dat] : ((named(X8) & named(Y9) & (![Y10 : obj, Y11 : obj] : ((p_r(X8, Y10) & ((?[V12 : dat, V13 : dat] : ($false & $true & $false & $true & (V12 != V13))) & (![V14 : dat, V15 : dat, V16 : dat] : (($false & $true & $false & $true & $false & $true) => ((V14 = V15) | (V14 = V16) | (V15 = V16))))) & p_r(X8, Y11) & ((?[V17 : dat, V18 : dat] : ($false & $true & $false & $true & (V17 != V18))) & (![V19 : dat, V20 : dat, V21 : dat] : (($false & $true & $false & $true & $false & $true) => ((V19 = V20) | (V19 = V21) | (V20 = V21)))))) => ((Y10 = Y11)))) & (![Y22 : obj, Y23 : obj] : ((p_r(Y9, Y22) & ((?[V24 : dat, V25 : dat] : ($false & $true & $false & $true & (V24 != V25))) & (![V26 : dat, V27 : dat, V28 : dat] : (($false & $true & $false & $true & $false & $true) => ((V26 = V27) | (V26 = V28) | (V27 = V28))))) & p_r(Y9, Y23) & ((?[V29 : dat, V30 : dat] : ($false & $true & $false & $true & (V29 != V30))) & (![V31 : dat, V32 : dat, V33 : dat] : (($false & $true & $false & $true & $false & $true) => ((V31 = V32) | (V31 = V33) | (V32 = V33)))))) => ((Y22 = Y23)))) & named(Z34) & $true & $true & dp_d(X8, W35) & dp_d(Y9, W35)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X36 : obj, Y37 : obj, Z42 : obj, W43 : dat] : ((named(X36) & named(Y37) & (?[Y38 : obj] : (p_r(X36, Y38) & (?[V39 : dat] : (dp_d(Y38, V39) & dt_string(V39))))) & (?[Y40 : obj] : (p_r(Y37, Y40) & (?[V41 : dat] : (dp_d(Y40, V41) & dt_string(V41))))) & named(Z42) & p_r(X36, Z42) & p_r(Y37, Z42) & dp_d(X36, W43) & dp_d(Y37, W43)) => (X36 = Y37)))).
tff(ax_6, axiom, $false).
