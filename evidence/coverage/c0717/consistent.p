% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj] : ((?[Y2 : obj, Y3 : obj] : (p_s(X1, Y2) & $false & p_s(X1, Y3) & $false & (Y2 != Y3))) => p_r(i_b, X1)))).
tff(ax_2, axiom, (![X4 : obj] : (((?[V5 : dat, V6 : dat] : (dp_d(X4, V5) & dt_string(V5) & dp_d(X4, V6) & dt_string(V6) & (V5 != V6))) & (![V7 : dat, V8 : dat, V9 : dat] : ((dp_d(X4, V7) & dt_string(V7) & dp_d(X4, V8) & dt_string(V8) & dp_d(X4, V9) & dt_string(V9)) => ((V7 = V8) | (V7 = V9) | (V8 = V9))))) <=> dp_d(X4, lit_int_0)))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj] : (p_s(Y11, X10) => (?[Y12 : obj] : (p_s(Y12, X10) & $true))))).
tff(ax_4, axiom, (![X13 : obj, V14 : dat] : ~(dp_d(X13, V14) & $false))).
tff(ax_5, axiom, ((?[Y15 : obj, Y16 : obj] : (p_r(Y15, i_a) & ((?[Y17 : obj] : (p_s(Y15, Y17) & $false)) & (![Y18 : obj, Y19 : obj] : ((p_s(Y15, Y18) & $false & p_s(Y15, Y19) & $false) => ((Y18 = Y19))))) & p_r(Y16, i_a) & ((?[Y20 : obj] : (p_s(Y16, Y20) & $false)) & (![Y21 : obj, Y22 : obj] : ((p_s(Y16, Y21) & $false & p_s(Y16, Y22) & $false) => ((Y21 = Y22))))) & (Y15 != Y16))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, i_a) & ((?[Y26 : obj] : (p_s(Y23, Y26) & $false)) & (![Y27 : obj, Y28 : obj] : ((p_s(Y23, Y27) & $false & p_s(Y23, Y28) & $false) => ((Y27 = Y28))))) & p_r(Y24, i_a) & ((?[Y29 : obj] : (p_s(Y24, Y29) & $false)) & (![Y30 : obj, Y31 : obj] : ((p_s(Y24, Y30) & $false & p_s(Y24, Y31) & $false) => ((Y30 = Y31))))) & p_r(Y25, i_a) & ((?[Y32 : obj] : (p_s(Y25, Y32) & $false)) & (![Y33 : obj, Y34 : obj] : ((p_s(Y25, Y33) & $false & p_s(Y25, Y34) & $false) => ((Y33 = Y34)))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))).
tff(ax_6, axiom, (i_a = i_b)).
