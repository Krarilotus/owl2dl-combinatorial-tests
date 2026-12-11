% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj] : (((X1 = i_a) | (X1 = i_b)) => (?[Y2 : obj] : (p_r(Y2, X1) & $false))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => $true))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($true => ((?[Y7 : obj] : (p_s(X5, Y7) & ((?[Y8 : obj, Y9 : obj] : (p_s(Y7, Y8) & $false & p_s(Y7, Y9) & $false & (Y8 != Y9))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y7, Y10) & $false & p_s(Y7, Y11) & $false & p_s(Y7, Y12) & $false) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))))) & (![Y13 : obj, Y14 : obj] : ((p_s(X5, Y13) & ((?[Y15 : obj, Y16 : obj] : (p_s(Y13, Y15) & $false & p_s(Y13, Y16) & $false & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y13, Y17) & $false & p_s(Y13, Y18) & $false & p_s(Y13, Y19) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & p_s(X5, Y14) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y14, Y20) & $false & p_s(Y14, Y21) & $false & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y14, Y22) & $false & p_s(Y14, Y23) & $false & p_s(Y14, Y24) & $false) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))))) => ((Y13 = Y14)))))))).
tff(ax_4, axiom, (![X25 : obj, Y26 : obj] : (p_r(X25, Y26) => p_r(Y26, X25)))).
tff(ax_5, axiom, (![X27 : obj, V28 : dat] : ($false => (((V28 = lit_int_1)) & (dt_integer(V28) & dt_int_le0(V28)))))).
tff(ax_6, axiom, (![X29 : obj, Y30 : obj, Z35 : obj] : ((named(X29) & named(Y30) & ($true & (![Y31 : obj] : ~(p_r(X29, Y31) & (?[Y32 : obj] : (p_s(Y31, Y32) & p_s(i_b, Y32)))))) & ($true & (![Y33 : obj] : ~(p_r(Y30, Y33) & (?[Y34 : obj] : (p_s(Y33, Y34) & p_s(i_b, Y34)))))) & named(Z35) & p_s(X29, Z35) & p_s(Y30, Z35)) => (X29 = Y30)))).
