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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_s(Y3, X1) & p_s(Y3, X2)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj] : p_r(X4, X4))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) => $true))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z13 : obj] : ((named(X7) & named(Y8) & (?[Y9 : obj] : (p_s(X7, Y9) & ($true & (![Y10 : obj] : ~(p_r(Y10, Y9) & p_r(i_b, Y10)))))) & (?[Y11 : obj] : (p_s(Y8, Y11) & ($true & (![Y12 : obj] : ~(p_r(Y12, Y11) & p_r(i_b, Y12)))))) & named(Z13) & p_r(X7, Z13) & p_r(Y8, Z13)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, Z40 : obj] : ((named(X14) & named(Y15) & ((?[Y16 : obj] : (p_r(X14, Y16) & (![V17 : dat, V18 : dat, V19 : dat] : (($false & $true & $false & $true & $false & $true) => ((V17 = V18) | (V17 = V19) | (V18 = V19)))))) & (![Y20 : obj, Y21 : obj] : ((p_r(X14, Y20) & (![V22 : dat, V23 : dat, V24 : dat] : (($false & $true & $false & $true & $false & $true) => ((V22 = V23) | (V22 = V24) | (V23 = V24)))) & p_r(X14, Y21) & (![V25 : dat, V26 : dat, V27 : dat] : (($false & $true & $false & $true & $false & $true) => ((V25 = V26) | (V25 = V27) | (V26 = V27))))) => ((Y20 = Y21))))) & ((?[Y28 : obj] : (p_r(Y15, Y28) & (![V29 : dat, V30 : dat, V31 : dat] : (($false & $true & $false & $true & $false & $true) => ((V29 = V30) | (V29 = V31) | (V30 = V31)))))) & (![Y32 : obj, Y33 : obj] : ((p_r(Y15, Y32) & (![V34 : dat, V35 : dat, V36 : dat] : (($false & $true & $false & $true & $false & $true) => ((V34 = V35) | (V34 = V36) | (V35 = V36)))) & p_r(Y15, Y33) & (![V37 : dat, V38 : dat, V39 : dat] : (($false & $true & $false & $true & $false & $true) => ((V37 = V38) | (V37 = V39) | (V38 = V39))))) => ((Y32 = Y33))))) & named(Z40) & p_s(X14, Z40) & p_s(Y15, Z40)) => (X14 = Y15)))).
tff(ax_6, axiom, (?[Y41 : obj] : (p_r(Y41, i_a) & (![Y42 : obj] : ~(p_s(Y42, Y41) & dp_d(Y42, lit_int_0)))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
