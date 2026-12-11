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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (c_B(X1) | (![Y2 : obj, Y3 : obj] : ((p_r(Y2, X1) & p_s(Y2, Y2) & p_r(Y3, X1) & p_s(Y3, Y3)) => ((Y2 = Y3)))))))).
tff(ax_2, axiom, (![X4 : obj] : ~(c_B(X4) & (![Y5 : obj, Y6 : obj] : ((p_r(Y5, X4) & p_s(Y5, Y5) & p_r(Y6, X4) & p_s(Y6, Y6)) => ((Y5 = Y6))))))).
tff(ax_3, axiom, (![X7 : obj, V8 : dat] : ~(dp_d(X7, V8) & $false))).
tff(ax_4, axiom, (![X9 : obj, V10 : dat] : ($false => (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(X9, Y11) & ((?[Y14 : obj] : (p_s(Y14, Y11) & dp_d(Y14, lit_int_0))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, Y11) & dp_d(Y15, lit_int_0) & p_s(Y16, Y11) & dp_d(Y16, lit_int_0)) => ((Y15 = Y16))))) & p_s(X9, Y12) & ((?[Y17 : obj] : (p_s(Y17, Y12) & dp_d(Y17, lit_int_0))) & (![Y18 : obj, Y19 : obj] : ((p_s(Y18, Y12) & dp_d(Y18, lit_int_0) & p_s(Y19, Y12) & dp_d(Y19, lit_int_0)) => ((Y18 = Y19))))) & p_s(X9, Y13) & ((?[Y20 : obj] : (p_s(Y20, Y13) & dp_d(Y20, lit_int_0))) & (![Y21 : obj, Y22 : obj] : ((p_s(Y21, Y13) & dp_d(Y21, lit_int_0) & p_s(Y22, Y13) & dp_d(Y22, lit_int_0)) => ((Y21 = Y22)))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, W37 : dat] : ((named(X23) & named(Y24) & (?[Y25 : obj, Y26 : obj] : (p_r(Y25, X23) & (![Y27 : obj, Y28 : obj] : ((p_s(Y25, Y27) & p_r(Y27, Y27) & p_s(Y25, Y28) & p_r(Y28, Y28)) => ((Y27 = Y28)))) & p_r(Y26, X23) & (![Y29 : obj, Y30 : obj] : ((p_s(Y26, Y29) & p_r(Y29, Y29) & p_s(Y26, Y30) & p_r(Y30, Y30)) => ((Y29 = Y30)))) & (Y25 != Y26))) & (?[Y31 : obj, Y32 : obj] : (p_r(Y31, Y24) & (![Y33 : obj, Y34 : obj] : ((p_s(Y31, Y33) & p_r(Y33, Y33) & p_s(Y31, Y34) & p_r(Y34, Y34)) => ((Y33 = Y34)))) & p_r(Y32, Y24) & (![Y35 : obj, Y36 : obj] : ((p_s(Y32, Y35) & p_r(Y35, Y35) & p_s(Y32, Y36) & p_r(Y36, Y36)) => ((Y35 = Y36)))) & (Y31 != Y32))) & dp_d(X23, W37) & dp_d(Y24, W37)) => (X23 = Y24)))).
tff(ax_6, axiom, $false).
tff(ax_7, axiom, ~(p_r(i_a, i_b))).
