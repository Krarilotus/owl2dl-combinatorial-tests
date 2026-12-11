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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![V3 : dat, V4 : dat, V5 : dat] : (($false & (~(dt_integer(V3))) & $false & (~(dt_integer(V4))) & $false & (~(dt_integer(V5)))) => ((V3 = V4) | (V3 = V5) | (V4 = V5))))))).
tff(ax_2, axiom, (![X6 : obj, V7 : dat] : ($false => ($true & dt_string(V7))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj, Z34 : obj, W35 : dat] : ((named(X8) & named(Y9) & ((?[Y10 : obj] : (p_s(X8, Y10) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y11, Y10) & ((Y11 = i_a) | (Y11 = i_b)) & p_s(Y12, Y10) & ((Y12 = i_a) | (Y12 = i_b)) & p_s(Y13, Y10) & ((Y13 = i_a) | (Y13 = i_b))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))) & (![Y14 : obj, Y15 : obj] : ((p_s(X8, Y14) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, Y14) & ((Y16 = i_a) | (Y16 = i_b)) & p_s(Y17, Y14) & ((Y17 = i_a) | (Y17 = i_b)) & p_s(Y18, Y14) & ((Y18 = i_a) | (Y18 = i_b))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & p_s(X8, Y15) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y19, Y15) & ((Y19 = i_a) | (Y19 = i_b)) & p_s(Y20, Y15) & ((Y20 = i_a) | (Y20 = i_b)) & p_s(Y21, Y15) & ((Y21 = i_a) | (Y21 = i_b))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) => ((Y14 = Y15))))) & ((?[Y22 : obj] : (p_s(Y9, Y22) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y22) & ((Y23 = i_a) | (Y23 = i_b)) & p_s(Y24, Y22) & ((Y24 = i_a) | (Y24 = i_b)) & p_s(Y25, Y22) & ((Y25 = i_a) | (Y25 = i_b))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y9, Y26) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y26) & ((Y28 = i_a) | (Y28 = i_b)) & p_s(Y29, Y26) & ((Y29 = i_a) | (Y29 = i_b)) & p_s(Y30, Y26) & ((Y30 = i_a) | (Y30 = i_b))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & p_s(Y9, Y27) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y31, Y27) & ((Y31 = i_a) | (Y31 = i_b)) & p_s(Y32, Y27) & ((Y32 = i_a) | (Y32 = i_b)) & p_s(Y33, Y27) & ((Y33 = i_a) | (Y33 = i_b))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) => ((Y26 = Y27))))) & named(Z34) & p_s(X8, Z34) & p_s(Y9, Z34) & dp_d(X8, W35) & dp_d(Y9, W35)) => (X8 = Y9)))).
tff(ax_4, axiom, (![X36 : obj, Y37 : obj, Z38 : obj] : ((named(X36) & named(Y37) & (c_A(X36) & p_s(X36, X36)) & (c_A(Y37) & p_s(Y37, Y37)) & named(Z38) & p_r(X36, Z38) & p_r(Y37, Z38)) => (X36 = Y37)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
