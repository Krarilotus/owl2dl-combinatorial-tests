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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (~(((X1 = i_a) | (X1 = i_b))))))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj] : (p_s(X2, Y3) => ((?[Y4 : obj, Y5 : obj] : (p_r(Y4, X2) & (?[Y6 : obj] : (p_r(Y4, Y6) & ((Y6 = i_a)))) & p_r(Y5, X2) & (?[Y7 : obj] : (p_r(Y5, Y7) & ((Y7 = i_a)))) & (Y4 != Y5))) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(Y8, X2) & (?[Y11 : obj] : (p_r(Y8, Y11) & ((Y11 = i_a)))) & p_r(Y9, X2) & (?[Y12 : obj] : (p_r(Y9, Y12) & ((Y12 = i_a)))) & p_r(Y10, X2) & (?[Y13 : obj] : (p_r(Y10, Y13) & ((Y13 = i_a))))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))))))).
tff(ax_3, axiom, (![X14 : obj] : $true)).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj, Z29 : obj, W30 : dat] : ((named(X15) & named(Y16) & (![Y17 : obj] : (p_r(X15, Y17) => ((?[Y18 : obj, Y19 : obj] : (p_r(Y18, Y17) & p_s(Y18, Y18) & p_r(Y19, Y17) & p_s(Y19, Y19) & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, Y17) & p_s(Y20, Y20) & p_r(Y21, Y17) & p_s(Y21, Y21) & p_r(Y22, Y17) & p_s(Y22, Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))))) & (![Y23 : obj] : (p_r(Y16, Y23) => ((?[Y24 : obj, Y25 : obj] : (p_r(Y24, Y23) & p_s(Y24, Y24) & p_r(Y25, Y23) & p_s(Y25, Y25) & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y23) & p_s(Y26, Y26) & p_r(Y27, Y23) & p_s(Y27, Y27) & p_r(Y28, Y23) & p_s(Y28, Y28)) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))))) & named(Z29) & p_r(Z29, X15) & p_r(Z29, Y16) & dp_d(X15, W30) & dp_d(Y16, W30)) => (X15 = Y16)))).
tff(ax_5, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
