% Question: A_sub_B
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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X2, X1) & $true) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($true => (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, Y5) & ((?[Y9 : obj] : (p_r(Y9, Y6) & $false)) & (![Y10 : obj, Y11 : obj] : ((p_r(Y10, Y6) & $false & p_r(Y11, Y6) & $false) => ((Y10 = Y11))))) & p_r(Y7, Y5) & ((?[Y12 : obj] : (p_r(Y12, Y7) & $false)) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, Y7) & $false & p_r(Y14, Y7) & $false) => ((Y13 = Y14))))) & p_r(Y8, Y5) & ((?[Y15 : obj] : (p_r(Y15, Y8) & $false)) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, Y8) & $false & p_r(Y17, Y8) & $false) => ((Y16 = Y17)))))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))).
tff(ax_3, axiom, (![X18 : obj, V19 : dat] : (dp_d(X18, V19) <=> $false))).
tff(ax_4, axiom, (![X20 : obj, Y21 : obj, Z34 : obj] : ((named(X20) & named(Y21) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y22, X20) & ($true & (![Y25 : obj] : ~(p_s(Y25, Y22) & ((Y25 = i_b))))) & p_s(Y23, X20) & ($true & (![Y26 : obj] : ~(p_s(Y26, Y23) & ((Y26 = i_b))))) & p_s(Y24, X20) & ($true & (![Y27 : obj] : ~(p_s(Y27, Y24) & ((Y27 = i_b)))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y21) & ($true & (![Y31 : obj] : ~(p_s(Y31, Y28) & ((Y31 = i_b))))) & p_s(Y29, Y21) & ($true & (![Y32 : obj] : ~(p_s(Y32, Y29) & ((Y32 = i_b))))) & p_s(Y30, Y21) & ($true & (![Y33 : obj] : ~(p_s(Y33, Y30) & ((Y33 = i_b)))))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & named(Z34) & $true & $true) => (X20 = Y21)))).
tff(ax_5, axiom, $true).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
