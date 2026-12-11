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
tff(ax_1, axiom, (![X1 : obj] : ~((?[V2 : dat] : (dp_d(X1, V2) & dt_integer(V2))) & $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => p_s(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => ((?[Y7 : obj] : (p_s(X5, Y7) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(Y7, Y8) & p_s(i_b, Y8) & p_r(Y7, Y9) & p_s(i_b, Y9) & p_r(Y7, Y10) & p_s(i_b, Y10)) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))))) & (![Y11 : obj, Y12 : obj] : ((p_s(X5, Y11) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y11, Y13) & p_s(i_b, Y13) & p_r(Y11, Y14) & p_s(i_b, Y14) & p_r(Y11, Y15) & p_s(i_b, Y15)) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))) & p_s(X5, Y12) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y12, Y16) & p_s(i_b, Y16) & p_r(Y12, Y17) & p_s(i_b, Y17) & p_r(Y12, Y18) & p_s(i_b, Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) => ((Y11 = Y12)))))))).
tff(ax_4, axiom, (![X19 : obj, Y20 : obj] : (p_r(X19, Y20) => ~(p_r(Y20, X19))))).
tff(ax_5, axiom, (![X21 : obj, Y22 : obj, Z27 : obj] : ((named(X21) & named(Y22) & (![Y23 : obj] : (p_s(Y23, X21) => ($true & (![Y24 : obj] : ~(p_r(Y24, Y23) & ((Y24 = i_b))))))) & (![Y25 : obj] : (p_s(Y25, Y22) => ($true & (![Y26 : obj] : ~(p_r(Y26, Y25) & ((Y26 = i_b))))))) & named(Z27) & p_s(X21, Z27) & p_s(Y22, Z27)) => (X21 = Y22)))).
tff(ax_6, axiom, (![X28 : obj, Y29 : obj, Z34 : obj, W35 : dat] : ((named(X28) & named(Y29) & (?[Y30 : obj] : (p_s(X28, Y30) & (?[Y31 : obj] : (p_r(Y30, Y31) & p_s(Y31, i_a))))) & (?[Y32 : obj] : (p_s(Y29, Y32) & (?[Y33 : obj] : (p_r(Y32, Y33) & p_s(Y33, i_a))))) & named(Z34) & p_s(X28, Z34) & p_s(Y29, Z34) & dp_d(X28, W35) & dp_d(Y29, W35)) => (X28 = Y29)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
