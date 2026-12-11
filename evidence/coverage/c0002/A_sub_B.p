% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj] : ((?[V2 : dat] : ($false & dt_integer(V2))) => p_s(X1, X1)))).
tff(ax_2, axiom, (![X3 : obj] : ~(((?[V4 : dat] : ($false & dt_string(V4))) & (![V5 : dat, V6 : dat] : (($false & dt_string(V5) & $false & dt_string(V6)) => ((V5 = V6))))) & p_s(i_b, X3)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($false => (![Y9 : obj] : ~(p_r(Y9, Y8) & ((?[Y10 : obj] : (p_s(Y9, Y10) & ((Y10 = i_b)))) & (![Y11 : obj, Y12 : obj] : ((p_s(Y9, Y11) & ((Y11 = i_b)) & p_s(Y9, Y12) & ((Y12 = i_b))) => ((Y11 = Y12)))))))))).
tff(ax_4, axiom, (![X13 : obj, V14 : dat] : ($false => (?[Y15 : obj, Y16 : obj] : (p_s(Y15, X13) & ((?[Y17 : obj, Y18 : obj] : (p_s(Y15, Y17) & p_s(i_b, Y17) & p_s(Y15, Y18) & p_s(i_b, Y18) & (Y17 != Y18))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y15, Y19) & p_s(i_b, Y19) & p_s(Y15, Y20) & p_s(i_b, Y20) & p_s(Y15, Y21) & p_s(i_b, Y21)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) & p_s(Y16, X13) & ((?[Y22 : obj, Y23 : obj] : (p_s(Y16, Y22) & p_s(i_b, Y22) & p_s(Y16, Y23) & p_s(i_b, Y23) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y16, Y24) & p_s(i_b, Y24) & p_s(Y16, Y25) & p_s(i_b, Y25) & p_s(Y16, Y26) & p_s(i_b, Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) & (Y15 != Y16)))))).
tff(ax_5, axiom, (![X27 : obj, Y28 : obj, Z29 : obj] : ((named(X27) & named(Y28) & $true & $true & named(Z29) & p_r(Z29, X27) & p_r(Z29, Y28)) => (X27 = Y28)))).
tff(ax_6, axiom, (![X30 : obj, Y31 : obj, Z36 : obj] : ((named(X30) & named(Y31) & (![V32 : dat, V33 : dat] : (($false & (~(((V32 = lit_int_0)))) & $false & (~(((V33 = lit_int_0))))) => ((V32 = V33)))) & (![V34 : dat, V35 : dat] : (($false & (~(((V34 = lit_int_0)))) & $false & (~(((V35 = lit_int_0))))) => ((V34 = V35)))) & named(Z36) & p_r(Z36, X30) & p_r(Z36, Y31)) => (X30 = Y31)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
