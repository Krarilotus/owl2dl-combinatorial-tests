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
tff(ax_1, axiom, (![X1 : obj] : ($true => $true))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj] : (p_s(X2, Y3) <=> p_r(Y3, X2)))).
tff(ax_3, axiom, (![X4 : obj] : p_r(X4, X4))).
tff(ax_4, axiom, (![X5 : obj, Y6 : obj, Z23 : obj, W24 : dat] : ((named(X5) & named(Y6) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, X5) & ((?[Y9 : obj] : (p_s(Y9, Y7) & ((Y9 = i_a) | (Y9 = i_b)))) & (![Y10 : obj, Y11 : obj] : ((p_s(Y10, Y7) & ((Y10 = i_a) | (Y10 = i_b)) & p_s(Y11, Y7) & ((Y11 = i_a) | (Y11 = i_b))) => ((Y10 = Y11))))) & p_s(Y8, X5) & ((?[Y12 : obj] : (p_s(Y12, Y8) & ((Y12 = i_a) | (Y12 = i_b)))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y13, Y8) & ((Y13 = i_a) | (Y13 = i_b)) & p_s(Y14, Y8) & ((Y14 = i_a) | (Y14 = i_b))) => ((Y13 = Y14)))))) => ((Y7 = Y8)))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, Y6) & ((?[Y17 : obj] : (p_s(Y17, Y15) & ((Y17 = i_a) | (Y17 = i_b)))) & (![Y18 : obj, Y19 : obj] : ((p_s(Y18, Y15) & ((Y18 = i_a) | (Y18 = i_b)) & p_s(Y19, Y15) & ((Y19 = i_a) | (Y19 = i_b))) => ((Y18 = Y19))))) & p_s(Y16, Y6) & ((?[Y20 : obj] : (p_s(Y20, Y16) & ((Y20 = i_a) | (Y20 = i_b)))) & (![Y21 : obj, Y22 : obj] : ((p_s(Y21, Y16) & ((Y21 = i_a) | (Y21 = i_b)) & p_s(Y22, Y16) & ((Y22 = i_a) | (Y22 = i_b))) => ((Y21 = Y22)))))) => ((Y15 = Y16)))) & named(Z23) & p_r(Z23, X5) & p_r(Z23, Y6) & dp_d(X5, W24) & dp_d(Y6, W24)) => (X5 = Y6)))).
tff(ax_5, axiom, (![X25 : obj, Y26 : obj, Z35 : obj] : ((named(X25) & named(Y26) & (![Y27 : obj] : ($false => (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y27, Y28) & p_s(i_b, Y28) & p_s(Y27, Y29) & p_s(i_b, Y29) & p_s(Y27, Y30) & p_s(i_b, Y30)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))))) & (![Y31 : obj] : ($false => (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y31, Y32) & p_s(i_b, Y32) & p_s(Y31, Y33) & p_s(i_b, Y33) & p_s(Y31, Y34) & p_s(i_b, Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))))) & named(Z35) & p_r(X25, Z35) & p_r(Y26, Z35)) => (X25 = Y26)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
