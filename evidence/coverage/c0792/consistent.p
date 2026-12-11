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
tff(ax_1, axiom, (![X1 : obj] : ~((![V2 : dat, V3 : dat, V4 : dat] : ((dp_d(X1, V2) & ((V2 = lit_int_0)) & dp_d(X1, V3) & ((V3 = lit_int_0)) & dp_d(X1, V4) & ((V4 = lit_int_0))) => ((V2 = V3) | (V2 = V4) | (V3 = V4)))) & $true))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => p_s(X5, Y6)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj, Z39 : obj, W40 : dat] : ((named(X7) & named(Y8) & ((?[Y9 : obj, Y10 : obj] : (p_s(Y9, X7) & (![Y11 : obj, Y12 : obj] : ((p_s(Y9, Y11) & $true & p_s(Y9, Y12) & $true) => ((Y11 = Y12)))) & p_s(Y10, X7) & (![Y13 : obj, Y14 : obj] : ((p_s(Y10, Y13) & $true & p_s(Y10, Y14) & $true) => ((Y13 = Y14)))) & (Y9 != Y10))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, X7) & (![Y18 : obj, Y19 : obj] : ((p_s(Y15, Y18) & $true & p_s(Y15, Y19) & $true) => ((Y18 = Y19)))) & p_s(Y16, X7) & (![Y20 : obj, Y21 : obj] : ((p_s(Y16, Y20) & $true & p_s(Y16, Y21) & $true) => ((Y20 = Y21)))) & p_s(Y17, X7) & (![Y22 : obj, Y23 : obj] : ((p_s(Y17, Y22) & $true & p_s(Y17, Y23) & $true) => ((Y22 = Y23))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & ((?[Y24 : obj, Y25 : obj] : (p_s(Y24, Y8) & (![Y26 : obj, Y27 : obj] : ((p_s(Y24, Y26) & $true & p_s(Y24, Y27) & $true) => ((Y26 = Y27)))) & p_s(Y25, Y8) & (![Y28 : obj, Y29 : obj] : ((p_s(Y25, Y28) & $true & p_s(Y25, Y29) & $true) => ((Y28 = Y29)))) & (Y24 != Y25))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, Y8) & (![Y33 : obj, Y34 : obj] : ((p_s(Y30, Y33) & $true & p_s(Y30, Y34) & $true) => ((Y33 = Y34)))) & p_s(Y31, Y8) & (![Y35 : obj, Y36 : obj] : ((p_s(Y31, Y35) & $true & p_s(Y31, Y36) & $true) => ((Y35 = Y36)))) & p_s(Y32, Y8) & (![Y37 : obj, Y38 : obj] : ((p_s(Y32, Y37) & $true & p_s(Y32, Y38) & $true) => ((Y37 = Y38))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & named(Z39) & p_s(X7, Z39) & p_s(Y8, Z39) & dp_d(X7, W40) & dp_d(Y8, W40)) => (X7 = Y8)))).
tff(ax_4, axiom, $false).
