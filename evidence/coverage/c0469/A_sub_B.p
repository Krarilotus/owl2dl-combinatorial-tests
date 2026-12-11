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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj] : (p_s(Y2, Y3) => (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_r(Y4, Y3) & c_B(Y4) & p_r(Y5, Y3) & c_B(Y5) & p_r(Y6, Y3) & c_B(Y6)) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : ($false => $true))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : ($false => $false))).
tff(ax_4, axiom, (![X11 : obj, V12 : dat] : (dp_d(X11, V12) => $true))).
tff(ax_5, axiom, (![X13 : obj, Y14 : obj, Z55 : obj] : ((named(X13) & named(Y14) & ((?[Y15 : obj, Y16 : obj] : (p_s(X13, Y15) & ((?[V17 : dat] : ($false & ((V17 = lit_int_0) | (V17 = lit_int_1)))) & (![V18 : dat, V19 : dat] : (($false & ((V18 = lit_int_0) | (V18 = lit_int_1)) & $false & ((V19 = lit_int_0) | (V19 = lit_int_1))) => ((V18 = V19))))) & p_s(X13, Y16) & ((?[V20 : dat] : ($false & ((V20 = lit_int_0) | (V20 = lit_int_1)))) & (![V21 : dat, V22 : dat] : (($false & ((V21 = lit_int_0) | (V21 = lit_int_1)) & $false & ((V22 = lit_int_0) | (V22 = lit_int_1))) => ((V21 = V22))))) & (Y15 != Y16))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(X13, Y23) & ((?[V26 : dat] : ($false & ((V26 = lit_int_0) | (V26 = lit_int_1)))) & (![V27 : dat, V28 : dat] : (($false & ((V27 = lit_int_0) | (V27 = lit_int_1)) & $false & ((V28 = lit_int_0) | (V28 = lit_int_1))) => ((V27 = V28))))) & p_s(X13, Y24) & ((?[V29 : dat] : ($false & ((V29 = lit_int_0) | (V29 = lit_int_1)))) & (![V30 : dat, V31 : dat] : (($false & ((V30 = lit_int_0) | (V30 = lit_int_1)) & $false & ((V31 = lit_int_0) | (V31 = lit_int_1))) => ((V30 = V31))))) & p_s(X13, Y25) & ((?[V32 : dat] : ($false & ((V32 = lit_int_0) | (V32 = lit_int_1)))) & (![V33 : dat, V34 : dat] : (($false & ((V33 = lit_int_0) | (V33 = lit_int_1)) & $false & ((V34 = lit_int_0) | (V34 = lit_int_1))) => ((V33 = V34)))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & ((?[Y35 : obj, Y36 : obj] : (p_s(Y14, Y35) & ((?[V37 : dat] : ($false & ((V37 = lit_int_0) | (V37 = lit_int_1)))) & (![V38 : dat, V39 : dat] : (($false & ((V38 = lit_int_0) | (V38 = lit_int_1)) & $false & ((V39 = lit_int_0) | (V39 = lit_int_1))) => ((V38 = V39))))) & p_s(Y14, Y36) & ((?[V40 : dat] : ($false & ((V40 = lit_int_0) | (V40 = lit_int_1)))) & (![V41 : dat, V42 : dat] : (($false & ((V41 = lit_int_0) | (V41 = lit_int_1)) & $false & ((V42 = lit_int_0) | (V42 = lit_int_1))) => ((V41 = V42))))) & (Y35 != Y36))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_s(Y14, Y43) & ((?[V46 : dat] : ($false & ((V46 = lit_int_0) | (V46 = lit_int_1)))) & (![V47 : dat, V48 : dat] : (($false & ((V47 = lit_int_0) | (V47 = lit_int_1)) & $false & ((V48 = lit_int_0) | (V48 = lit_int_1))) => ((V47 = V48))))) & p_s(Y14, Y44) & ((?[V49 : dat] : ($false & ((V49 = lit_int_0) | (V49 = lit_int_1)))) & (![V50 : dat, V51 : dat] : (($false & ((V50 = lit_int_0) | (V50 = lit_int_1)) & $false & ((V51 = lit_int_0) | (V51 = lit_int_1))) => ((V50 = V51))))) & p_s(Y14, Y45) & ((?[V52 : dat] : ($false & ((V52 = lit_int_0) | (V52 = lit_int_1)))) & (![V53 : dat, V54 : dat] : (($false & ((V53 = lit_int_0) | (V53 = lit_int_1)) & $false & ((V54 = lit_int_0) | (V54 = lit_int_1))) => ((V53 = V54)))))) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45))))) & named(Z55) & p_r(Z55, X13) & p_r(Z55, Y14)) => (X13 = Y14)))).
tff(ax_6, axiom, p_s(i_a, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
