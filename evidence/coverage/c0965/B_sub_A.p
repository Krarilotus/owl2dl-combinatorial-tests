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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => (((X1 = i_a) | (X1 = i_b)) | ((X1 = i_b)))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => (?[Y5 : obj, Y6 : obj] : (p_s(X3, Y5) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(Y5, Y7) & c_A(Y7) & p_s(Y5, Y8) & c_A(Y8) & p_s(Y5, Y9) & c_A(Y9)) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))) & p_s(X3, Y6) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y6, Y10) & c_A(Y10) & p_s(Y6, Y11) & c_A(Y11) & p_s(Y6, Y12) & c_A(Y12)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))) & (Y5 != Y6)))))).
tff(ax_3, axiom, (![X13 : obj, V14 : dat] : (dp_d(X13, V14) <=> $false))).
tff(ax_4, axiom, (![V15 : dat] : (dt_def_dt(V15) <=> ((dt_integer(V15) & dt_int_ge1(V15)) & $true)))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z34 : obj] : ((named(X16) & named(Y17) & (![Y18 : obj, Y19 : obj] : ((p_s(Y18, X16) & ((?[Y20 : obj] : (p_r(Y20, Y18) & ((Y20 = i_a) | (Y20 = i_b)))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y18) & ((Y21 = i_a) | (Y21 = i_b)) & p_r(Y22, Y18) & ((Y22 = i_a) | (Y22 = i_b))) => ((Y21 = Y22))))) & p_s(Y19, X16) & ((?[Y23 : obj] : (p_r(Y23, Y19) & ((Y23 = i_a) | (Y23 = i_b)))) & (![Y24 : obj, Y25 : obj] : ((p_r(Y24, Y19) & ((Y24 = i_a) | (Y24 = i_b)) & p_r(Y25, Y19) & ((Y25 = i_a) | (Y25 = i_b))) => ((Y24 = Y25)))))) => ((Y18 = Y19)))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y26, Y17) & ((?[Y28 : obj] : (p_r(Y28, Y26) & ((Y28 = i_a) | (Y28 = i_b)))) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y26) & ((Y29 = i_a) | (Y29 = i_b)) & p_r(Y30, Y26) & ((Y30 = i_a) | (Y30 = i_b))) => ((Y29 = Y30))))) & p_s(Y27, Y17) & ((?[Y31 : obj] : (p_r(Y31, Y27) & ((Y31 = i_a) | (Y31 = i_b)))) & (![Y32 : obj, Y33 : obj] : ((p_r(Y32, Y27) & ((Y32 = i_a) | (Y32 = i_b)) & p_r(Y33, Y27) & ((Y33 = i_a) | (Y33 = i_b))) => ((Y32 = Y33)))))) => ((Y26 = Y27)))) & named(Z34) & p_r(X16, Z34) & p_r(Y17, Z34)) => (X16 = Y17)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
