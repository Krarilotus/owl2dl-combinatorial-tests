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
tff(ax_1, axiom, (![X1 : obj] : ((?[Y2 : obj, Y3 : obj] : (p_r(Y2, X1) & dp_d(Y2, lit_int_1) & p_r(Y3, X1) & dp_d(Y3, lit_int_1) & (Y2 != Y3))) => p_r(i_a, X1)))).
tff(ax_2, axiom, (![X4 : obj] : ~(((?[Y5 : obj] : (p_r(Y5, X4) & p_s(i_b, Y5))) & (![Y6 : obj, Y7 : obj] : ((p_r(Y6, X4) & p_s(i_b, Y6) & p_r(Y7, X4) & p_s(i_b, Y7)) => ((Y6 = Y7))))) & p_r(X4, X4)))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj] : (p_r(Y9, X8) => (![Y10 : obj] : (p_s(X8, Y10) => (![V11 : dat] : ($false => dt_string(V11)))))))).
tff(ax_4, axiom, (![X12 : obj, V13 : dat] : ~(dp_d(X12, V13) & $false))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, Z28 : obj] : ((named(X14) & named(Y15) & ($true & (![Y16 : obj] : ~(p_s(Y16, X14) & ((?[Y17 : obj, Y18 : obj] : (p_r(Y17, Y16) & dp_d(Y17, lit_int_1) & p_r(Y18, Y16) & dp_d(Y18, lit_int_1) & (Y17 != Y18))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_r(Y19, Y16) & dp_d(Y19, lit_int_1) & p_r(Y20, Y16) & dp_d(Y20, lit_int_1) & p_r(Y21, Y16) & dp_d(Y21, lit_int_1)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))))))) & ($true & (![Y22 : obj] : ~(p_s(Y22, Y15) & ((?[Y23 : obj, Y24 : obj] : (p_r(Y23, Y22) & dp_d(Y23, lit_int_1) & p_r(Y24, Y22) & dp_d(Y24, lit_int_1) & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y22) & dp_d(Y25, lit_int_1) & p_r(Y26, Y22) & dp_d(Y26, lit_int_1) & p_r(Y27, Y22) & dp_d(Y27, lit_int_1)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))))) & named(Z28) & p_s(X14, Z28) & p_s(Y15, Z28)) => (X14 = Y15)))).
tff(ax_6, axiom, (![X29 : obj, Y30 : obj, Z31 : obj, W32 : dat] : ((named(X29) & named(Y30) & (((X29 = i_a) | (X29 = i_b)) & $true) & (((Y30 = i_a) | (Y30 = i_b)) & $true) & named(Z31) & $true & $true & dp_d(X29, W32) & dp_d(Y30, W32)) => (X29 = Y30)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
