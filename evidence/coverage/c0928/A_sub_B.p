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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(Y3, X1) & ((?[Y6 : obj, Y7 : obj] : (p_r(Y3, Y6) & ((Y6 = i_a) | (Y6 = i_b)) & p_r(Y3, Y7) & ((Y7 = i_a) | (Y7 = i_b)) & (Y6 != Y7))) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(Y3, Y8) & ((Y8 = i_a) | (Y8 = i_b)) & p_r(Y3, Y9) & ((Y9 = i_a) | (Y9 = i_b)) & p_r(Y3, Y10) & ((Y10 = i_a) | (Y10 = i_b))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))) & p_s(Y4, X1) & ((?[Y11 : obj, Y12 : obj] : (p_r(Y4, Y11) & ((Y11 = i_a) | (Y11 = i_b)) & p_r(Y4, Y12) & ((Y12 = i_a) | (Y12 = i_b)) & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y4, Y13) & ((Y13 = i_a) | (Y13 = i_b)) & p_r(Y4, Y14) & ((Y14 = i_a) | (Y14 = i_b)) & p_r(Y4, Y15) & ((Y15 = i_a) | (Y15 = i_b))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & p_s(Y5, X1) & ((?[Y16 : obj, Y17 : obj] : (p_r(Y5, Y16) & ((Y16 = i_a) | (Y16 = i_b)) & p_r(Y5, Y17) & ((Y17 = i_a) | (Y17 = i_b)) & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y5, Y18) & ((Y18 = i_a) | (Y18 = i_b)) & p_r(Y5, Y19) & ((Y19 = i_a) | (Y19 = i_b)) & p_r(Y5, Y20) & ((Y20 = i_a) | (Y20 = i_b))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X21 : obj] : ~(p_s(X21, X21)))).
tff(ax_3, axiom, (![X22 : obj, Y23 : obj, Z24 : obj] : (($true & $true) => $true))).
tff(ax_4, axiom, (![X25 : obj, V26 : dat] : (dp_d(X25, V26) <=> $false))).
tff(ax_5, axiom, (![X27 : obj, V28 : dat] : (dp_d(X27, V28) => (![Y29 : obj] : ~(p_s(X27, Y29) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, Y29) & p_r(Y30, Y30) & p_r(Y31, Y29) & p_r(Y31, Y31) & p_r(Y32, Y29) & p_r(Y32, Y32)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))))))).
tff(ax_6, axiom, (![X33 : obj, Y34 : obj, Z39 : obj, W40 : dat] : ((named(X33) & named(Y34) & ($true & (![Y35 : obj] : ~(p_r(X33, Y35) & (?[Y36 : obj] : ($false & $true))))) & ($true & (![Y37 : obj] : ~(p_r(Y34, Y37) & (?[Y38 : obj] : ($false & $true))))) & named(Z39) & p_s(X33, Z39) & p_s(Y34, Z39) & dp_d(X33, W40) & dp_d(Y34, W40)) => (X33 = Y34)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
