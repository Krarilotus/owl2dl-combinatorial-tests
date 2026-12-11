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
tff(ax_1, axiom, (![X1 : obj] : ((![V2 : dat, V3 : dat, V4 : dat] : ((dp_d(X1, V2) & ((V2 = lit_int_1)) & dp_d(X1, V3) & ((V3 = lit_int_1)) & dp_d(X1, V4) & ((V4 = lit_int_1))) => ((V2 = V3) | (V2 = V4) | (V3 = V4)))) <=> $true))).
tff(ax_2, axiom, (![X5 : obj] : ~((![Y6 : obj] : (p_r(Y6, X5) => dp_d(Y6, lit_int_1))) & p_r(X5, X5)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($true <=> $true))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => (?[Y11 : obj] : (p_r(Y10, Y11) & p_r(Y11, Y11)))))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, W30 : dat] : ((named(X12) & named(Y13) & (![Y14 : obj, Y15 : obj] : ((p_r(Y14, X12) & ((?[Y16 : obj] : (p_r(Y16, Y14) & $false)) & (![Y17 : obj, Y18 : obj] : ((p_r(Y17, Y14) & $false & p_r(Y18, Y14) & $false) => ((Y17 = Y18))))) & p_r(Y15, X12) & ((?[Y19 : obj] : (p_r(Y19, Y15) & $false)) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, Y15) & $false & p_r(Y21, Y15) & $false) => ((Y20 = Y21)))))) => ((Y14 = Y15)))) & (![Y22 : obj, Y23 : obj] : ((p_r(Y22, Y13) & ((?[Y24 : obj] : (p_r(Y24, Y22) & $false)) & (![Y25 : obj, Y26 : obj] : ((p_r(Y25, Y22) & $false & p_r(Y26, Y22) & $false) => ((Y25 = Y26))))) & p_r(Y23, Y13) & ((?[Y27 : obj] : (p_r(Y27, Y23) & $false)) & (![Y28 : obj, Y29 : obj] : ((p_r(Y28, Y23) & $false & p_r(Y29, Y23) & $false) => ((Y28 = Y29)))))) => ((Y22 = Y23)))) & dp_d(X12, W30) & dp_d(Y13, W30)) => (X12 = Y13)))).
tff(ax_6, axiom, (![X31 : obj, Y32 : obj, Z33 : obj, W34 : dat] : ((named(X31) & named(Y32) & (dp_d(X31, lit_int_1) & p_s(i_b, X31)) & (dp_d(Y32, lit_int_1) & p_s(i_b, Y32)) & named(Z33) & p_s(X31, Z33) & p_s(Y32, Z33) & dp_d(X31, W34) & dp_d(Y32, W34)) => (X31 = Y32)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
