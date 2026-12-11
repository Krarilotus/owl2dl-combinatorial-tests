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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (?[Y3 : obj] : (p_r(X1, Y3) & $true))))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) <=> $false))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : ~(dp_d(X6, V7) & $false))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : ($false => (![Y10 : obj] : ($true => (![V11 : dat, V12 : dat, V13 : dat] : ((dp_d(Y10, V11) & ((V11 = lit_int_0) | (V11 = lit_int_1)) & dp_d(Y10, V12) & ((V12 = lit_int_0) | (V12 = lit_int_1)) & dp_d(Y10, V13) & ((V13 = lit_int_0) | (V13 = lit_int_1))) => ((V11 = V12) | (V11 = V13) | (V12 = V13))))))))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, Z36 : obj, W37 : dat] : ((named(X14) & named(Y15) & ((?[Y16 : obj, Y17 : obj] : (p_r(Y16, X14) & (?[Y18 : obj] : (p_r(Y16, Y18) & ((Y18 = i_a) | (Y18 = i_b)))) & p_r(Y17, X14) & (?[Y19 : obj] : (p_r(Y17, Y19) & ((Y19 = i_a) | (Y19 = i_b)))) & (Y16 != Y17))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, X14) & (?[Y23 : obj] : (p_r(Y20, Y23) & ((Y23 = i_a) | (Y23 = i_b)))) & p_r(Y21, X14) & (?[Y24 : obj] : (p_r(Y21, Y24) & ((Y24 = i_a) | (Y24 = i_b)))) & p_r(Y22, X14) & (?[Y25 : obj] : (p_r(Y22, Y25) & ((Y25 = i_a) | (Y25 = i_b))))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y26, Y15) & (?[Y28 : obj] : (p_r(Y26, Y28) & ((Y28 = i_a) | (Y28 = i_b)))) & p_r(Y27, Y15) & (?[Y29 : obj] : (p_r(Y27, Y29) & ((Y29 = i_a) | (Y29 = i_b)))) & (Y26 != Y27))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, Y15) & (?[Y33 : obj] : (p_r(Y30, Y33) & ((Y33 = i_a) | (Y33 = i_b)))) & p_r(Y31, Y15) & (?[Y34 : obj] : (p_r(Y31, Y34) & ((Y34 = i_a) | (Y34 = i_b)))) & p_r(Y32, Y15) & (?[Y35 : obj] : (p_r(Y32, Y35) & ((Y35 = i_a) | (Y35 = i_b))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & named(Z36) & p_s(Z36, X14) & p_s(Z36, Y15) & dp_d(X14, W37) & dp_d(Y15, W37)) => (X14 = Y15)))).
tff(ax_6, axiom, p_s(i_b, i_a)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
