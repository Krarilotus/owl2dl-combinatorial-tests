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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (~(((?[Y3 : obj, Y4 : obj] : (p_s(Y2, Y3) & p_s(Y3, i_a) & p_s(Y2, Y4) & p_s(Y4, i_a) & (Y3 != Y4))) & (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_s(Y2, Y5) & p_s(Y5, i_a) & p_s(Y2, Y6) & p_s(Y6, i_a) & p_s(Y2, Y7) & p_s(Y7, i_a)) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))))).
tff(ax_2, axiom, (![X8 : obj, Y9 : obj, Y10 : obj] : ((p_s(Y9, X8) & p_s(Y10, X8)) => (Y9 = Y10)))).
tff(ax_3, axiom, (![X11 : obj] : $false)).
tff(ax_4, axiom, (![X12 : obj, V13 : dat] : ($false => (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(X12, Y14) & (![Y17 : obj] : ~(p_s(Y14, Y17) & $true)) & p_s(X12, Y15) & (![Y18 : obj] : ~(p_s(Y15, Y18) & $true)) & p_s(X12, Y16) & (![Y19 : obj] : ~(p_s(Y16, Y19) & $true))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z34 : obj, W35 : dat] : ((named(X20) & named(Y21) & ((?[Y22 : obj] : (p_r(X20, Y22) & ($true & (![Y23 : obj] : ~(p_s(Y23, Y22) & p_s(Y23, Y23)))))) & (![Y24 : obj, Y25 : obj] : ((p_r(X20, Y24) & ($true & (![Y26 : obj] : ~(p_s(Y26, Y24) & p_s(Y26, Y26)))) & p_r(X20, Y25) & ($true & (![Y27 : obj] : ~(p_s(Y27, Y25) & p_s(Y27, Y27))))) => ((Y24 = Y25))))) & ((?[Y28 : obj] : (p_r(Y21, Y28) & ($true & (![Y29 : obj] : ~(p_s(Y29, Y28) & p_s(Y29, Y29)))))) & (![Y30 : obj, Y31 : obj] : ((p_r(Y21, Y30) & ($true & (![Y32 : obj] : ~(p_s(Y32, Y30) & p_s(Y32, Y32)))) & p_r(Y21, Y31) & ($true & (![Y33 : obj] : ~(p_s(Y33, Y31) & p_s(Y33, Y33))))) => ((Y30 = Y31))))) & named(Z34) & p_s(Z34, X20) & p_s(Z34, Y21) & dp_d(X20, W35) & dp_d(Y21, W35)) => (X20 = Y21)))).
tff(ax_6, axiom, (i_a != i_b)).
