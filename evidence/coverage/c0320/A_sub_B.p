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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(Y3, X1) & (?[V6 : dat] : ($false & (dt_integer(V6) & dt_int_ge1(V6)))) & p_s(Y4, X1) & (?[V7 : dat] : ($false & (dt_integer(V7) & dt_int_ge1(V7)))) & p_s(Y5, X1) & (?[V8 : dat] : ($false & (dt_integer(V8) & dt_int_ge1(V8))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X9 : obj] : ~(p_r(X9, X9)))).
tff(ax_3, axiom, (![X10 : obj, V11 : dat] : (dp_d(X10, V11) => $true))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj, Z24 : obj, W25 : dat] : ((named(X12) & named(Y13) & ((?[Y14 : obj, Y15 : obj] : (p_s(Y14, X12) & p_s(Y14, Y14) & p_s(Y15, X12) & p_s(Y15, Y15) & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, X12) & p_s(Y16, Y16) & p_s(Y17, X12) & p_s(Y17, Y17) & p_s(Y18, X12) & p_s(Y18, Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) & ((?[Y19 : obj, Y20 : obj] : (p_s(Y19, Y13) & p_s(Y19, Y19) & p_s(Y20, Y13) & p_s(Y20, Y20) & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, Y13) & p_s(Y21, Y21) & p_s(Y22, Y13) & p_s(Y22, Y22) & p_s(Y23, Y13) & p_s(Y23, Y23)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & named(Z24) & p_s(X12, Z24) & p_s(Y13, Z24) & dp_d(X12, W25) & dp_d(Y13, W25)) => (X12 = Y13)))).
tff(ax_5, axiom, (![X26 : obj, Y27 : obj, W32 : dat] : ((named(X26) & named(Y27) & (?[Y28 : obj] : (p_s(Y28, X26) & (?[V29 : dat] : (dp_d(Y28, V29) & dt_integer(V29))))) & (?[Y30 : obj] : (p_s(Y30, Y27) & (?[V31 : dat] : (dp_d(Y30, V31) & dt_integer(V31))))) & dp_d(X26, W32) & dp_d(Y27, W32)) => (X26 = Y27)))).
tff(ax_6, axiom, (![X33 : obj, Y34 : obj, Z35 : obj, W36 : dat] : ((named(X33) & named(Y34) & $true & $true & named(Z35) & p_s(Z35, X33) & p_s(Z35, Y34) & dp_d(X33, W36) & dp_d(Y34, W36)) => (X33 = Y34)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
