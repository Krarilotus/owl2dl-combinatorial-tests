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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj] : ~(p_s(Y3, X1) & (![V4 : dat, V5 : dat, V6 : dat] : ((dp_d(Y3, V4) & ((V4 = lit_int_1)) & dp_d(Y3, V5) & ((V5 = lit_int_1)) & dp_d(Y3, V6) & ((V6 = lit_int_1))) => ((V4 = V5) | (V4 = V6) | (V5 = V6))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : ($true => (p_s(X7, X7) & $true)))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => (?[Y11 : obj] : (p_s(Y11, X9) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y11) & $true & p_s(Y13, Y11) & $true & p_s(Y14, Y11) & $true) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))))))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj] : ($false => (?[Y17 : obj] : ($false & (~(((Y17 = i_a) | (Y17 = i_b))))))))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, W28 : dat] : ((named(X18) & named(Y19) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, X18) & ($true & (![Y22 : obj] : ~(p_s(Y20, Y22) & dp_d(Y22, lit_int_0)))) & p_r(Y21, X18) & ($true & (![Y23 : obj] : ~(p_s(Y21, Y23) & dp_d(Y23, lit_int_0))))) => ((Y20 = Y21)))) & (![Y24 : obj, Y25 : obj] : ((p_r(Y24, Y19) & ($true & (![Y26 : obj] : ~(p_s(Y24, Y26) & dp_d(Y26, lit_int_0)))) & p_r(Y25, Y19) & ($true & (![Y27 : obj] : ~(p_s(Y25, Y27) & dp_d(Y27, lit_int_0))))) => ((Y24 = Y25)))) & dp_d(X18, W28) & dp_d(Y19, W28)) => (X18 = Y19)))).
tff(ax_6, axiom, (![X29 : obj, Y30 : obj, Z39 : obj] : ((named(X29) & named(Y30) & (![Y31 : obj, Y32 : obj] : ((p_r(Y31, X29) & (![V33 : dat] : ($false => $true)) & p_r(Y32, X29) & (![V34 : dat] : ($false => $true))) => ((Y31 = Y32)))) & (![Y35 : obj, Y36 : obj] : ((p_r(Y35, Y30) & (![V37 : dat] : ($false => $true)) & p_r(Y36, Y30) & (![V38 : dat] : ($false => $true))) => ((Y35 = Y36)))) & named(Z39) & p_r(X29, Z39) & p_r(Y30, Z39)) => (X29 = Y30)))).
