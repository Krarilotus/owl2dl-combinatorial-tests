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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj] : p_s(X3, X3))).
tff(ax_3, axiom, (![X4 : obj, V5 : dat] : ($false => (((V5 = lit_int_0)) | $true)))).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj, Z24 : obj] : ((named(X6) & named(Y7) & (?[Y8 : obj, Y9 : obj] : (p_r(X6, Y8) & ((?[Y10 : obj] : (p_s(Y10, Y8) & $true)) & (![Y11 : obj, Y12 : obj] : ((p_s(Y11, Y8) & $true & p_s(Y12, Y8) & $true) => ((Y11 = Y12))))) & p_r(X6, Y9) & ((?[Y13 : obj] : (p_s(Y13, Y9) & $true)) & (![Y14 : obj, Y15 : obj] : ((p_s(Y14, Y9) & $true & p_s(Y15, Y9) & $true) => ((Y14 = Y15))))) & (Y8 != Y9))) & (?[Y16 : obj, Y17 : obj] : (p_r(Y7, Y16) & ((?[Y18 : obj] : (p_s(Y18, Y16) & $true)) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y16) & $true & p_s(Y20, Y16) & $true) => ((Y19 = Y20))))) & p_r(Y7, Y17) & ((?[Y21 : obj] : (p_s(Y21, Y17) & $true)) & (![Y22 : obj, Y23 : obj] : ((p_s(Y22, Y17) & $true & p_s(Y23, Y17) & $true) => ((Y22 = Y23))))) & (Y16 != Y17))) & named(Z24) & p_r(X6, Z24) & p_r(Y7, Z24)) => (X6 = Y7)))).
tff(ax_5, axiom, (![X25 : obj, Y26 : obj, Z33 : obj, W34 : dat] : ((named(X25) & named(Y26) & (?[Y27 : obj] : (p_r(X25, Y27) & (![Y28 : obj, Y29 : obj] : ((p_r(Y27, Y28) & dp_d(Y28, lit_int_1) & p_r(Y27, Y29) & dp_d(Y29, lit_int_1)) => ((Y28 = Y29)))))) & (?[Y30 : obj] : (p_r(Y26, Y30) & (![Y31 : obj, Y32 : obj] : ((p_r(Y30, Y31) & dp_d(Y31, lit_int_1) & p_r(Y30, Y32) & dp_d(Y32, lit_int_1)) => ((Y31 = Y32)))))) & named(Z33) & p_s(X25, Z33) & p_s(Y26, Z33) & dp_d(X25, W34) & dp_d(Y26, W34)) => (X25 = Y26)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
