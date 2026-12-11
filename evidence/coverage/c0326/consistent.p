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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(X1, Y3) & ((?[V6 : dat, V7 : dat] : ($false & ((V6 = lit_int_0) | (V6 = lit_int_1)) & $false & ((V7 = lit_int_0) | (V7 = lit_int_1)) & (V6 != V7))) & (![V8 : dat, V9 : dat, V10 : dat] : (($false & ((V8 = lit_int_0) | (V8 = lit_int_1)) & $false & ((V9 = lit_int_0) | (V9 = lit_int_1)) & $false & ((V10 = lit_int_0) | (V10 = lit_int_1))) => ((V8 = V9) | (V8 = V10) | (V9 = V10))))) & p_s(X1, Y4) & ((?[V11 : dat, V12 : dat] : ($false & ((V11 = lit_int_0) | (V11 = lit_int_1)) & $false & ((V12 = lit_int_0) | (V12 = lit_int_1)) & (V11 != V12))) & (![V13 : dat, V14 : dat, V15 : dat] : (($false & ((V13 = lit_int_0) | (V13 = lit_int_1)) & $false & ((V14 = lit_int_0) | (V14 = lit_int_1)) & $false & ((V15 = lit_int_0) | (V15 = lit_int_1))) => ((V13 = V14) | (V13 = V15) | (V14 = V15))))) & p_s(X1, Y5) & ((?[V16 : dat, V17 : dat] : ($false & ((V16 = lit_int_0) | (V16 = lit_int_1)) & $false & ((V17 = lit_int_0) | (V17 = lit_int_1)) & (V16 != V17))) & (![V18 : dat, V19 : dat, V20 : dat] : (($false & ((V18 = lit_int_0) | (V18 = lit_int_1)) & $false & ((V19 = lit_int_0) | (V19 = lit_int_1)) & $false & ((V20 = lit_int_0) | (V20 = lit_int_1))) => ((V18 = V19) | (V18 = V20) | (V19 = V20)))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X21 : obj, Y22 : obj] : (p_r(Y22, X21) => (p_r(Y22, i_b) & p_s(i_a, Y22))))).
tff(ax_3, axiom, (![X23 : obj, Y24 : obj, Z37 : obj] : ((named(X23) & named(Y24) & (![Y25 : obj, Y26 : obj] : ((p_r(Y25, X23) & (![V27 : dat, V28 : dat] : (($false & dt_integer(V27) & $false & dt_integer(V28)) => ((V27 = V28)))) & p_r(Y26, X23) & (![V29 : dat, V30 : dat] : (($false & dt_integer(V29) & $false & dt_integer(V30)) => ((V29 = V30))))) => ((Y25 = Y26)))) & (![Y31 : obj, Y32 : obj] : ((p_r(Y31, Y24) & (![V33 : dat, V34 : dat] : (($false & dt_integer(V33) & $false & dt_integer(V34)) => ((V33 = V34)))) & p_r(Y32, Y24) & (![V35 : dat, V36 : dat] : (($false & dt_integer(V35) & $false & dt_integer(V36)) => ((V35 = V36))))) => ((Y31 = Y32)))) & named(Z37) & $true & $true) => (X23 = Y24)))).
tff(ax_4, axiom, (![X38 : obj, Y39 : obj, Z42 : obj] : ((named(X38) & named(Y39) & ($true & (![Y40 : obj] : ~(p_r(X38, Y40) & $true))) & ($true & (![Y41 : obj] : ~(p_r(Y39, Y41) & $true))) & named(Z42) & $true & $true) => (X38 = Y39)))).
tff(ax_5, axiom, $false).
tff(ax_6, axiom, (i_a = i_b)).
