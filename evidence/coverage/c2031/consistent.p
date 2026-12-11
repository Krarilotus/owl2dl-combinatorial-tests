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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_s(X2, X1) & p_s(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($false => $false))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z12 : obj, W13 : dat] : ((named(X6) & named(Y7) & (?[Y8 : obj] : (p_r(X6, Y8) & (![Y9 : obj] : ~(p_r(Y8, Y9) & p_s(Y9, i_a))))) & (?[Y10 : obj] : (p_r(Y7, Y10) & (![Y11 : obj] : ~(p_r(Y10, Y11) & p_s(Y11, i_a))))) & named(Z12) & $true & $true & dp_d(X6, W13) & dp_d(Y7, W13)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj, Z18 : obj, W19 : dat] : ((named(X14) & named(Y15) & (~(($true & (![V16 : dat] : ~(dp_d(X14, V16) & dt_string(V16)))))) & (~(($true & (![V17 : dat] : ~(dp_d(Y15, V17) & dt_string(V17)))))) & named(Z18) & p_r(X14, Z18) & p_r(Y15, Z18) & dp_d(X14, W19) & dp_d(Y15, W19)) => (X14 = Y15)))).
tff(ax_5, axiom, ((?[Y20 : obj, Y21 : obj] : (p_r(Y20, i_b) & ((?[Y22 : obj] : (p_r(Y20, Y22) & $true)) & (![Y23 : obj, Y24 : obj] : ((p_r(Y20, Y23) & $true & p_r(Y20, Y24) & $true) => ((Y23 = Y24))))) & p_r(Y21, i_b) & ((?[Y25 : obj] : (p_r(Y21, Y25) & $true)) & (![Y26 : obj, Y27 : obj] : ((p_r(Y21, Y26) & $true & p_r(Y21, Y27) & $true) => ((Y26 = Y27))))) & (Y20 != Y21))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y28, i_b) & ((?[Y31 : obj] : (p_r(Y28, Y31) & $true)) & (![Y32 : obj, Y33 : obj] : ((p_r(Y28, Y32) & $true & p_r(Y28, Y33) & $true) => ((Y32 = Y33))))) & p_r(Y29, i_b) & ((?[Y34 : obj] : (p_r(Y29, Y34) & $true)) & (![Y35 : obj, Y36 : obj] : ((p_r(Y29, Y35) & $true & p_r(Y29, Y36) & $true) => ((Y35 = Y36))))) & p_r(Y30, i_b) & ((?[Y37 : obj] : (p_r(Y30, Y37) & $true)) & (![Y38 : obj, Y39 : obj] : ((p_r(Y30, Y38) & $true & p_r(Y30, Y39) & $true) => ((Y38 = Y39)))))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))))).
tff(ax_6, axiom, $false).
