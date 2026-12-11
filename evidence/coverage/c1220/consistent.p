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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => ((?[Y3 : obj, Y4 : obj] : (p_r(Y3, X1) & (![V5 : dat, V6 : dat, V7 : dat] : (($false & ((V5 = lit_int_0) | (V5 = lit_int_1)) & $false & ((V6 = lit_int_0) | (V6 = lit_int_1)) & $false & ((V7 = lit_int_0) | (V7 = lit_int_1))) => ((V5 = V6) | (V5 = V7) | (V6 = V7)))) & p_r(Y4, X1) & (![V8 : dat, V9 : dat, V10 : dat] : (($false & ((V8 = lit_int_0) | (V8 = lit_int_1)) & $false & ((V9 = lit_int_0) | (V9 = lit_int_1)) & $false & ((V10 = lit_int_0) | (V10 = lit_int_1))) => ((V8 = V9) | (V8 = V10) | (V9 = V10)))) & (Y3 != Y4))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y11, X1) & (![V14 : dat, V15 : dat, V16 : dat] : (($false & ((V14 = lit_int_0) | (V14 = lit_int_1)) & $false & ((V15 = lit_int_0) | (V15 = lit_int_1)) & $false & ((V16 = lit_int_0) | (V16 = lit_int_1))) => ((V14 = V15) | (V14 = V16) | (V15 = V16)))) & p_r(Y12, X1) & (![V17 : dat, V18 : dat, V19 : dat] : (($false & ((V17 = lit_int_0) | (V17 = lit_int_1)) & $false & ((V18 = lit_int_0) | (V18 = lit_int_1)) & $false & ((V19 = lit_int_0) | (V19 = lit_int_1))) => ((V17 = V18) | (V17 = V19) | (V18 = V19)))) & p_r(Y13, X1) & (![V20 : dat, V21 : dat, V22 : dat] : (($false & ((V20 = lit_int_0) | (V20 = lit_int_1)) & $false & ((V21 = lit_int_0) | (V21 = lit_int_1)) & $false & ((V22 = lit_int_0) | (V22 = lit_int_1))) => ((V20 = V21) | (V20 = V22) | (V21 = V22))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
tff(ax_2, axiom, (![X23 : obj] : $false)).
tff(ax_3, axiom, (![X24 : obj, V25 : dat] : (dp_d(X24, V25) => $true))).
tff(ax_4, axiom, (![X26 : obj, V27 : dat] : ($false => (![Y28 : obj] : (p_s(X26, Y28) => (?[Y29 : obj, Y30 : obj] : (p_r(Y28, Y29) & p_s(Y29, Y29) & p_r(Y28, Y30) & p_s(Y30, Y30) & (Y29 != Y30)))))))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z33 : obj, W34 : dat] : ((named(X31) & named(Y32) & ($false | $false) & ($false | $false) & named(Z33) & p_s(Z33, X31) & p_s(Z33, Y32) & dp_d(X31, W34) & dp_d(Y32, W34)) => (X31 = Y32)))).
