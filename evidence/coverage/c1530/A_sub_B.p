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
tff(ax_1, axiom, (![X1 : obj] : ~((?[Y2 : obj] : ($false & p_s(Y2, Y2))) & $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => (?[V5 : dat] : (dp_d(X3, V5) & (~(((V5 = lit_int_0))))))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_r(Y7, X6) => (?[Y8 : obj] : (p_r(Y7, Y8) & (![V9 : dat, V10 : dat, V11 : dat] : ((dp_d(Y8, V9) & dt_integer(V9) & dp_d(Y8, V10) & dt_integer(V10) & dp_d(Y8, V11) & dt_integer(V11)) => ((V9 = V10) | (V9 = V11) | (V10 = V11))))))))).
tff(ax_4, axiom, (![X12 : obj, V13 : dat, V14 : dat] : (($false & $false) => (V13 = V14)))).
tff(ax_5, axiom, (![V15 : dat] : (dt_def_dt(V15) <=> (((V15 = lit_int_0)) & $true)))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z36 : obj, W37 : dat] : ((named(X16) & named(Y17) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(X16, Y18) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y18) & p_s(Y21, i_b) & p_r(Y22, Y18) & p_s(Y22, i_b)) => ((Y21 = Y22)))) & p_s(X16, Y19) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, Y19) & p_s(Y23, i_b) & p_r(Y24, Y19) & p_s(Y24, i_b)) => ((Y23 = Y24)))) & p_s(X16, Y20) & (![Y25 : obj, Y26 : obj] : ((p_r(Y25, Y20) & p_s(Y25, i_b) & p_r(Y26, Y20) & p_s(Y26, i_b)) => ((Y25 = Y26))))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y17, Y27) & (![Y30 : obj, Y31 : obj] : ((p_r(Y30, Y27) & p_s(Y30, i_b) & p_r(Y31, Y27) & p_s(Y31, i_b)) => ((Y30 = Y31)))) & p_s(Y17, Y28) & (![Y32 : obj, Y33 : obj] : ((p_r(Y32, Y28) & p_s(Y32, i_b) & p_r(Y33, Y28) & p_s(Y33, i_b)) => ((Y32 = Y33)))) & p_s(Y17, Y29) & (![Y34 : obj, Y35 : obj] : ((p_r(Y34, Y29) & p_s(Y34, i_b) & p_r(Y35, Y29) & p_s(Y35, i_b)) => ((Y34 = Y35))))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & named(Z36) & $true & $true & dp_d(X16, W37) & dp_d(Y17, W37)) => (X16 = Y17)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
