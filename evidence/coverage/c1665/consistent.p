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
tff(ax_1, axiom, (![X1 : obj] : ($true => p_r(X1, i_a)))).
tff(ax_2, axiom, (![X2 : obj] : ((?[V3 : dat] : (dp_d(X2, V3) & (dt_integer(V3) & dt_int_le0(V3)))) <=> p_s(X2, X2)))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj] : ~(p_r(X4, Y5) & p_s(Y5, X4)))).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj] : (p_r(X6, Y7) <=> p_s(X6, Y7)))).
tff(ax_5, axiom, (![X8 : obj, Y9 : obj, Z18 : obj, W19 : dat] : ((named(X8) & named(Y9) & (![Y10 : obj] : (p_s(X8, Y10) => ((?[Y11 : obj] : (p_s(Y11, Y10) & $false)) & (![Y12 : obj, Y13 : obj] : ((p_s(Y12, Y10) & $false & p_s(Y13, Y10) & $false) => ((Y12 = Y13))))))) & (![Y14 : obj] : (p_s(Y9, Y14) => ((?[Y15 : obj] : (p_s(Y15, Y14) & $false)) & (![Y16 : obj, Y17 : obj] : ((p_s(Y16, Y14) & $false & p_s(Y17, Y14) & $false) => ((Y16 = Y17))))))) & named(Z18) & p_r(Z18, X8) & p_r(Z18, Y9) & dp_d(X8, W19) & dp_d(Y9, W19)) => (X8 = Y9)))).
tff(ax_6, axiom, (![X20 : obj, Y21 : obj, Z32 : obj] : ((named(X20) & named(Y21) & ((?[Y22 : obj, Y23 : obj] : (p_r(Y22, X20) & $true & p_r(Y23, X20) & $true & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, X20) & $true & p_r(Y25, X20) & $true & p_r(Y26, X20) & $true) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) & ((?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y21) & $true & p_r(Y28, Y21) & $true & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y29, Y21) & $true & p_r(Y30, Y21) & $true & p_r(Y31, Y21) & $true) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) & named(Z32) & p_s(Z32, X20) & p_s(Z32, Y21)) => (X20 = Y21)))).
