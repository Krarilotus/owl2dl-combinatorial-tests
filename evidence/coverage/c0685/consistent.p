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
tff(ax_1, axiom, (![X1 : obj] : (p_r(i_b, X1) => (![Y2 : obj, Y3 : obj] : ((p_s(X1, Y2) & ((Y2 = i_a) | (Y2 = i_b)) & p_s(X1, Y3) & ((Y3 = i_a) | (Y3 = i_b))) => ((Y2 = Y3))))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => (p_r(X4, i_a) & $false)))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : ($false => $true))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : ($false => ($true | dt_integer(V9))))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z20 : obj, W21 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj] : ~(p_r(Y12, X10) & ((?[Y13 : obj] : (p_r(Y12, Y13) & p_s(Y13, Y13))) & (![Y14 : obj, Y15 : obj] : ((p_r(Y12, Y14) & p_s(Y14, Y14) & p_r(Y12, Y15) & p_s(Y15, Y15)) => ((Y14 = Y15))))))) & (![Y16 : obj] : ~(p_r(Y16, Y11) & ((?[Y17 : obj] : (p_r(Y16, Y17) & p_s(Y17, Y17))) & (![Y18 : obj, Y19 : obj] : ((p_r(Y16, Y18) & p_s(Y18, Y18) & p_r(Y16, Y19) & p_s(Y19, Y19)) => ((Y18 = Y19))))))) & named(Z20) & p_r(X10, Z20) & p_r(Y11, Z20) & dp_d(X10, W21) & dp_d(Y11, W21)) => (X10 = Y11)))).
tff(ax_6, axiom, ((?[Y22 : obj, Y23 : obj] : (p_s(Y22, i_a) & (?[Y24 : obj, Y25 : obj] : (p_r(Y22, Y24) & p_r(i_a, Y24) & p_r(Y22, Y25) & p_r(i_a, Y25) & (Y24 != Y25))) & p_s(Y23, i_a) & (?[Y26 : obj, Y27 : obj] : (p_r(Y23, Y26) & p_r(i_a, Y26) & p_r(Y23, Y27) & p_r(i_a, Y27) & (Y26 != Y27))) & (Y22 != Y23))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, i_a) & (?[Y31 : obj, Y32 : obj] : (p_r(Y28, Y31) & p_r(i_a, Y31) & p_r(Y28, Y32) & p_r(i_a, Y32) & (Y31 != Y32))) & p_s(Y29, i_a) & (?[Y33 : obj, Y34 : obj] : (p_r(Y29, Y33) & p_r(i_a, Y33) & p_r(Y29, Y34) & p_r(i_a, Y34) & (Y33 != Y34))) & p_s(Y30, i_a) & (?[Y35 : obj, Y36 : obj] : (p_r(Y30, Y35) & p_r(i_a, Y35) & p_r(Y30, Y36) & p_r(i_a, Y36) & (Y35 != Y36)))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))))).
