% Question: B_sub_A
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
tff(ax_1, axiom, (![X1 : obj] : ~(($true & (![Y2 : obj] : ~(p_r(X1, Y2) & $false))) & p_r(X1, X1)))).
tff(ax_2, axiom, (![X3 : obj] : (c_B(X3) <=> ($true | $false)))).
tff(ax_3, axiom, (![X4 : obj] : ~($true & $false))).
tff(ax_4, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => ((?[Y7 : obj, Y8 : obj] : (p_r(Y6, Y7) & ($true & (![Y9 : obj] : ~(p_r(Y7, Y9) & $true))) & p_r(Y6, Y8) & ($true & (![Y10 : obj] : ~(p_r(Y8, Y10) & $true))) & (Y7 != Y8))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y6, Y11) & ($true & (![Y14 : obj] : ~(p_r(Y11, Y14) & $true))) & p_r(Y6, Y12) & ($true & (![Y15 : obj] : ~(p_r(Y12, Y15) & $true))) & p_r(Y6, Y13) & ($true & (![Y16 : obj] : ~(p_r(Y13, Y16) & $true)))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj] : (p_r(Y18, X17) => ((?[Y19 : obj] : (p_s(Y19, Y18) & (![V20 : dat, V21 : dat] : (($false & dt_integer(V20) & $false & dt_integer(V21)) => ((V20 = V21)))))) & (![Y22 : obj, Y23 : obj] : ((p_s(Y22, Y18) & (![V24 : dat, V25 : dat] : (($false & dt_integer(V24) & $false & dt_integer(V25)) => ((V24 = V25)))) & p_s(Y23, Y18) & (![V26 : dat, V27 : dat] : (($false & dt_integer(V26) & $false & dt_integer(V27)) => ((V26 = V27))))) => ((Y22 = Y23)))))))).
tff(ax_6, axiom, (![X28 : obj] : $true)).
tff(ax_7, axiom, (![X29 : obj, Y30 : obj, Z35 : obj] : ((named(X29) & named(Y30) & (![Y31 : obj] : (p_s(X29, Y31) => (?[Y32 : obj] : (p_r(Y31, Y32) & p_s(Y32, Y32))))) & (![Y33 : obj] : (p_s(Y30, Y33) => (?[Y34 : obj] : (p_r(Y33, Y34) & p_s(Y34, Y34))))) & named(Z35) & p_r(Z35, X29) & p_r(Z35, Y30)) => (X29 = Y30)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
