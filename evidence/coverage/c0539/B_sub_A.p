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
tff(ax_1, axiom, (![X1 : obj] : ($false => (?[V2 : dat, V3 : dat] : (dp_d(X1, V2) & (dt_integer(V2) & dt_int_ge1(V2)) & dp_d(X1, V3) & (dt_integer(V3) & dt_int_ge1(V3)) & (V2 != V3)))))).
tff(ax_2, axiom, (![X4 : obj] : ~(((?[V5 : dat, V6 : dat] : ($false & (dt_integer(V5) & dt_int_ge1(V5)) & $false & (dt_integer(V6) & dt_int_ge1(V6)) & (V5 != V6))) & (![V7 : dat, V8 : dat, V9 : dat] : (($false & (dt_integer(V7) & dt_int_ge1(V7)) & $false & (dt_integer(V8) & dt_int_ge1(V8)) & $false & (dt_integer(V9) & dt_int_ge1(V9))) => ((V7 = V8) | (V7 = V9) | (V8 = V9))))) & $false))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj] : (p_s(Y11, X10) => (![Y12 : obj] : (p_r(Y11, Y12) => (![V13 : dat, V14 : dat, V15 : dat] : ((dp_d(Y12, V13) & $true & dp_d(Y12, V14) & $true & dp_d(Y12, V15) & $true) => ((V13 = V14) | (V13 = V15) | (V14 = V15))))))))).
tff(ax_4, axiom, (![X16 : obj] : p_s(X16, X16))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj, Z31 : obj, W32 : dat] : ((named(X17) & named(Y18) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_r(X17, Y19) & (?[V22 : dat] : ($false & $true)) & p_r(X17, Y20) & (?[V23 : dat] : ($false & $true)) & p_r(X17, Y21) & (?[V24 : dat] : ($false & $true))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y18, Y25) & (?[V28 : dat] : ($false & $true)) & p_r(Y18, Y26) & (?[V29 : dat] : ($false & $true)) & p_r(Y18, Y27) & (?[V30 : dat] : ($false & $true))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & named(Z31) & p_s(X17, Z31) & p_s(Y18, Z31) & dp_d(X17, W32) & dp_d(Y18, W32)) => (X17 = Y18)))).
tff(ax_6, axiom, p_r(i_a, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
