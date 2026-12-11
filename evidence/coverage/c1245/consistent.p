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
tff(ax_1, axiom, (![X1 : obj] : (p_s(X1, i_b) <=> (![Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, i_a)))))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : (dp_d(X3, V4) => ((?[Y5 : obj, Y6 : obj] : (p_r(Y5, X3) & ((?[Y7 : obj, Y8 : obj] : (p_s(Y7, Y5) & $false & p_s(Y8, Y5) & $false & (Y7 != Y8))) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_s(Y9, Y5) & $false & p_s(Y10, Y5) & $false & p_s(Y11, Y5) & $false) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))) & p_r(Y6, X3) & ((?[Y12 : obj, Y13 : obj] : (p_s(Y12, Y6) & $false & p_s(Y13, Y6) & $false & (Y12 != Y13))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, Y6) & $false & p_s(Y15, Y6) & $false & p_s(Y16, Y6) & $false) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & (Y5 != Y6))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, X3) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y20, Y17) & $false & p_s(Y21, Y17) & $false & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y22, Y17) & $false & p_s(Y23, Y17) & $false & p_s(Y24, Y17) & $false) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & p_r(Y18, X3) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y25, Y18) & $false & p_s(Y26, Y18) & $false & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, Y18) & $false & p_s(Y28, Y18) & $false & p_s(Y29, Y18) & $false) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & p_r(Y19, X3) & ((?[Y30 : obj, Y31 : obj] : (p_s(Y30, Y19) & $false & p_s(Y31, Y19) & $false & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y32, Y19) & $false & p_s(Y33, Y19) & $false & p_s(Y34, Y19) & $false) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
tff(ax_3, axiom, (![X35 : obj, Y36 : obj, Z41 : obj] : ((named(X35) & named(Y36) & (?[V37 : dat, V38 : dat] : ($false & (~(dt_integer(V37))) & $false & (~(dt_integer(V38))) & (V37 != V38))) & (?[V39 : dat, V40 : dat] : ($false & (~(dt_integer(V39))) & $false & (~(dt_integer(V40))) & (V39 != V40))) & named(Z41) & p_r(Z41, X35) & p_r(Z41, Y36)) => (X35 = Y36)))).
tff(ax_4, axiom, dp_d(i_b, lit_int_0)).
tff(ax_5, axiom, (i_a != i_b)).
