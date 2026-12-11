% Question: B_sub_A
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => p_r(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) <=> p_s(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => ((?[Y7 : obj, Y8 : obj] : (p_s(Y7, X5) & (?[Y9 : obj] : (p_r(Y7, Y9) & ((Y9 = i_a) | (Y9 = i_b)))) & p_s(Y8, X5) & (?[Y10 : obj] : (p_r(Y8, Y10) & ((Y10 = i_a) | (Y10 = i_b)))) & (Y7 != Y8))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y11, X5) & (?[Y14 : obj] : (p_r(Y11, Y14) & ((Y14 = i_a) | (Y14 = i_b)))) & p_s(Y12, X5) & (?[Y15 : obj] : (p_r(Y12, Y15) & ((Y15 = i_a) | (Y15 = i_b)))) & p_s(Y13, X5) & (?[Y16 : obj] : (p_r(Y13, Y16) & ((Y16 = i_a) | (Y16 = i_b))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj] : (p_r(X17, Y18) => p_r(Y18, X17)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z25 : obj] : ((named(X19) & named(Y20) & (?[Y21 : obj] : (p_s(X19, Y21) & (?[Y22 : obj] : (p_r(Y21, Y22) & p_s(Y22, i_a))))) & (?[Y23 : obj] : (p_s(Y20, Y23) & (?[Y24 : obj] : (p_r(Y23, Y24) & p_s(Y24, i_a))))) & named(Z25) & p_s(Z25, X19) & p_s(Z25, Y20)) => (X19 = Y20)))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z34 : obj] : ((named(X26) & named(Y27) & (![Y28 : obj] : ~(p_r(X26, Y28) & (![V29 : dat, V30 : dat] : ((dp_d(Y28, V29) & (dt_integer(V29) & dt_int_ge1(V29)) & dp_d(Y28, V30) & (dt_integer(V30) & dt_int_ge1(V30))) => ((V29 = V30)))))) & (![Y31 : obj] : ~(p_r(Y27, Y31) & (![V32 : dat, V33 : dat] : ((dp_d(Y31, V32) & (dt_integer(V32) & dt_int_ge1(V32)) & dp_d(Y31, V33) & (dt_integer(V33) & dt_int_ge1(V33))) => ((V32 = V33)))))) & named(Z34) & p_r(X26, Z34) & p_r(Y27, Z34)) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
