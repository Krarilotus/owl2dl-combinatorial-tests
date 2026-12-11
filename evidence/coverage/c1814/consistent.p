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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_s(X1, Y3) & p_s(X2, Y3)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : ~(dp_d(X4, V5) & $false))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z20 : obj, W21 : dat] : ((named(X6) & named(Y7) & ((?[Y8 : obj] : (p_r(X6, Y8) & ($true & (![Y9 : obj] : ~(p_r(Y9, Y8) & p_r(Y9, i_b)))))) & (![Y10 : obj, Y11 : obj] : ((p_r(X6, Y10) & ($true & (![Y12 : obj] : ~(p_r(Y12, Y10) & p_r(Y12, i_b)))) & p_r(X6, Y11) & ($true & (![Y13 : obj] : ~(p_r(Y13, Y11) & p_r(Y13, i_b))))) => ((Y10 = Y11))))) & ((?[Y14 : obj] : (p_r(Y7, Y14) & ($true & (![Y15 : obj] : ~(p_r(Y15, Y14) & p_r(Y15, i_b)))))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y7, Y16) & ($true & (![Y18 : obj] : ~(p_r(Y18, Y16) & p_r(Y18, i_b)))) & p_r(Y7, Y17) & ($true & (![Y19 : obj] : ~(p_r(Y19, Y17) & p_r(Y19, i_b))))) => ((Y16 = Y17))))) & named(Z20) & p_s(X6, Z20) & p_s(Y7, Z20) & dp_d(X6, W21) & dp_d(Y7, W21)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X22 : obj, Y23 : obj, Z48 : obj] : ((named(X22) & named(Y23) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(X22, Y24) & (![V27 : dat, V28 : dat, V29 : dat] : ((dp_d(Y24, V27) & $true & dp_d(Y24, V28) & $true & dp_d(Y24, V29) & $true) => ((V27 = V28) | (V27 = V29) | (V28 = V29)))) & p_r(X22, Y25) & (![V30 : dat, V31 : dat, V32 : dat] : ((dp_d(Y25, V30) & $true & dp_d(Y25, V31) & $true & dp_d(Y25, V32) & $true) => ((V30 = V31) | (V30 = V32) | (V31 = V32)))) & p_r(X22, Y26) & (![V33 : dat, V34 : dat, V35 : dat] : ((dp_d(Y26, V33) & $true & dp_d(Y26, V34) & $true & dp_d(Y26, V35) & $true) => ((V33 = V34) | (V33 = V35) | (V34 = V35))))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y23, Y36) & (![V39 : dat, V40 : dat, V41 : dat] : ((dp_d(Y36, V39) & $true & dp_d(Y36, V40) & $true & dp_d(Y36, V41) & $true) => ((V39 = V40) | (V39 = V41) | (V40 = V41)))) & p_r(Y23, Y37) & (![V42 : dat, V43 : dat, V44 : dat] : ((dp_d(Y37, V42) & $true & dp_d(Y37, V43) & $true & dp_d(Y37, V44) & $true) => ((V42 = V43) | (V42 = V44) | (V43 = V44)))) & p_r(Y23, Y38) & (![V45 : dat, V46 : dat, V47 : dat] : ((dp_d(Y38, V45) & $true & dp_d(Y38, V46) & $true & dp_d(Y38, V47) & $true) => ((V45 = V46) | (V45 = V47) | (V46 = V47))))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & named(Z48) & $true & $true) => (X22 = Y23)))).
tff(ax_5, axiom, $false).
