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
tff(ax_1, axiom, (![X1 : obj] : ($false <=> $true))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj] : ($true => ((?[Y4 : obj, Y5 : obj] : (p_r(X2, Y4) & ((?[V6 : dat, V7 : dat] : ($false & ((V6 = lit_int_0) | (V6 = lit_int_1)) & $false & ((V7 = lit_int_0) | (V7 = lit_int_1)) & (V6 != V7))) & (![V8 : dat, V9 : dat, V10 : dat] : (($false & ((V8 = lit_int_0) | (V8 = lit_int_1)) & $false & ((V9 = lit_int_0) | (V9 = lit_int_1)) & $false & ((V10 = lit_int_0) | (V10 = lit_int_1))) => ((V8 = V9) | (V8 = V10) | (V9 = V10))))) & p_r(X2, Y5) & ((?[V11 : dat, V12 : dat] : ($false & ((V11 = lit_int_0) | (V11 = lit_int_1)) & $false & ((V12 = lit_int_0) | (V12 = lit_int_1)) & (V11 != V12))) & (![V13 : dat, V14 : dat, V15 : dat] : (($false & ((V13 = lit_int_0) | (V13 = lit_int_1)) & $false & ((V14 = lit_int_0) | (V14 = lit_int_1)) & $false & ((V15 = lit_int_0) | (V15 = lit_int_1))) => ((V13 = V14) | (V13 = V15) | (V14 = V15))))) & (Y4 != Y5))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(X2, Y16) & ((?[V19 : dat, V20 : dat] : ($false & ((V19 = lit_int_0) | (V19 = lit_int_1)) & $false & ((V20 = lit_int_0) | (V20 = lit_int_1)) & (V19 != V20))) & (![V21 : dat, V22 : dat, V23 : dat] : (($false & ((V21 = lit_int_0) | (V21 = lit_int_1)) & $false & ((V22 = lit_int_0) | (V22 = lit_int_1)) & $false & ((V23 = lit_int_0) | (V23 = lit_int_1))) => ((V21 = V22) | (V21 = V23) | (V22 = V23))))) & p_r(X2, Y17) & ((?[V24 : dat, V25 : dat] : ($false & ((V24 = lit_int_0) | (V24 = lit_int_1)) & $false & ((V25 = lit_int_0) | (V25 = lit_int_1)) & (V24 != V25))) & (![V26 : dat, V27 : dat, V28 : dat] : (($false & ((V26 = lit_int_0) | (V26 = lit_int_1)) & $false & ((V27 = lit_int_0) | (V27 = lit_int_1)) & $false & ((V28 = lit_int_0) | (V28 = lit_int_1))) => ((V26 = V27) | (V26 = V28) | (V27 = V28))))) & p_r(X2, Y18) & ((?[V29 : dat, V30 : dat] : ($false & ((V29 = lit_int_0) | (V29 = lit_int_1)) & $false & ((V30 = lit_int_0) | (V30 = lit_int_1)) & (V29 != V30))) & (![V31 : dat, V32 : dat, V33 : dat] : (($false & ((V31 = lit_int_0) | (V31 = lit_int_1)) & $false & ((V32 = lit_int_0) | (V32 = lit_int_1)) & $false & ((V33 = lit_int_0) | (V33 = lit_int_1))) => ((V31 = V32) | (V31 = V33) | (V32 = V33)))))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))))))).
tff(ax_3, axiom, (![X34 : obj, V35 : dat] : (dp_d(X34, V35) => $true))).
tff(ax_4, axiom, (![X36 : obj, Y37 : obj, Z42 : obj, W43 : dat] : ((named(X36) & named(Y37) & (~((?[Y38 : obj, Y39 : obj] : (p_s(Y38, X36) & $true & p_s(Y39, X36) & $true & (Y38 != Y39))))) & (~((?[Y40 : obj, Y41 : obj] : (p_s(Y40, Y37) & $true & p_s(Y41, Y37) & $true & (Y40 != Y41))))) & named(Z42) & p_s(Z42, X36) & p_s(Z42, Y37) & dp_d(X36, W43) & dp_d(Y37, W43)) => (X36 = Y37)))).
tff(ax_5, axiom, p_r(i_b, i_b)).
tff(ax_6, axiom, ~(p_s(i_b, i_a))).
