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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ((?[V2 : dat] : ($false & dt_integer(V2))) | p_r(X1, X1))))).
tff(ax_2, axiom, (![X3 : obj] : ~((?[V4 : dat] : ($false & dt_integer(V4))) & p_r(X3, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($false => $false))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : (p_r(Y8, X7) => $true))).
tff(ax_5, axiom, (![X9 : obj, V10 : dat] : ($false => (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y11, X9) & ($true & (![V14 : dat] : ~(dp_d(Y11, V14) & ((V14 = lit_int_0))))) & p_r(Y12, X9) & ($true & (![V15 : dat] : ~(dp_d(Y12, V15) & ((V15 = lit_int_0))))) & p_r(Y13, X9) & ($true & (![V16 : dat] : ~(dp_d(Y13, V16) & ((V16 = lit_int_0)))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))).
tff(ax_6, axiom, (![X17 : obj, Y18 : obj, Z31 : obj] : ((named(X17) & named(Y18) & (?[Y19 : obj] : ($true & ((?[Y20 : obj, Y21 : obj] : (p_r(Y19, Y20) & $true & p_r(Y19, Y21) & $true & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y19, Y22) & $true & p_r(Y19, Y23) & $true & p_r(Y19, Y24) & $true) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))))) & (?[Y25 : obj] : ($true & ((?[Y26 : obj, Y27 : obj] : (p_r(Y25, Y26) & $true & p_r(Y25, Y27) & $true & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y25, Y28) & $true & p_r(Y25, Y29) & $true & p_r(Y25, Y30) & $true) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))))) & named(Z31) & p_r(Z31, X17) & p_r(Z31, Y18)) => (X17 = Y18)))).
tff(ax_7, axiom, (![Y32 : obj] : ~(p_r(i_b, Y32) & (![V33 : dat, V34 : dat, V35 : dat] : (($false & dt_integer(V33) & $false & dt_integer(V34) & $false & dt_integer(V35)) => ((V33 = V34) | (V33 = V35) | (V34 = V35))))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
