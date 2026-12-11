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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => ((?[Y3 : obj] : (p_r(Y2, Y3) & (?[V4 : dat] : (dp_d(Y3, V4) & $true)))) & (![Y5 : obj, Y6 : obj] : ((p_r(Y2, Y5) & (?[V7 : dat] : (dp_d(Y5, V7) & $true)) & p_r(Y2, Y6) & (?[V8 : dat] : (dp_d(Y6, V8) & $true))) => ((Y5 = Y6)))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj, Y11 : obj] : ((p_s(X9, Y10) & p_s(X9, Y11)) => (Y10 = Y11)))).
tff(ax_3, axiom, (![X12 : obj, Y13 : obj] : (p_s(Y13, X12) => ~(p_s(X12, Y13))))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj, Z36 : obj, W37 : dat] : ((named(X14) & named(Y15) & ((?[Y16 : obj, Y17 : obj] : (p_r(X14, Y16) & (?[Y18 : obj] : ($false & p_r(Y18, Y18))) & p_r(X14, Y17) & (?[Y19 : obj] : ($false & p_r(Y19, Y19))) & (Y16 != Y17))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(X14, Y20) & (?[Y23 : obj] : ($false & p_r(Y23, Y23))) & p_r(X14, Y21) & (?[Y24 : obj] : ($false & p_r(Y24, Y24))) & p_r(X14, Y22) & (?[Y25 : obj] : ($false & p_r(Y25, Y25)))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y15, Y26) & (?[Y28 : obj] : ($false & p_r(Y28, Y28))) & p_r(Y15, Y27) & (?[Y29 : obj] : ($false & p_r(Y29, Y29))) & (Y26 != Y27))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y15, Y30) & (?[Y33 : obj] : ($false & p_r(Y33, Y33))) & p_r(Y15, Y31) & (?[Y34 : obj] : ($false & p_r(Y34, Y34))) & p_r(Y15, Y32) & (?[Y35 : obj] : ($false & p_r(Y35, Y35)))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & named(Z36) & $true & $true & dp_d(X14, W37) & dp_d(Y15, W37)) => (X14 = Y15)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
