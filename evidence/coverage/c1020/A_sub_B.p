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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => (?[Y3 : obj] : (p_s(Y2, Y3) & (?[Y4 : obj, Y5 : obj] : (p_s(Y3, Y4) & p_r(Y4, i_b) & p_s(Y3, Y5) & p_r(Y5, i_b) & (Y4 != Y5)))))))).
tff(ax_2, axiom, (![X6 : obj, Y7 : obj] : ($false => (?[Y8 : obj, Y9 : obj] : (p_s(Y7, Y8) & (?[V10 : dat, V11 : dat] : (dp_d(Y8, V10) & ((V10 = lit_int_1)) & dp_d(Y8, V11) & ((V11 = lit_int_1)) & (V10 != V11))) & p_s(Y7, Y9) & (?[V12 : dat, V13 : dat] : (dp_d(Y9, V12) & ((V12 = lit_int_1)) & dp_d(Y9, V13) & ((V13 = lit_int_1)) & (V12 != V13))) & (Y8 != Y9)))))).
tff(ax_3, axiom, (![X14 : obj] : p_r(X14, X14))).
tff(ax_4, axiom, (![V15 : dat] : (dt_def_dt(V15) <=> (((V15 = lit_int_0) | (V15 = lit_int_1)) & dt_string(V15))))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z30 : obj, W31 : dat] : ((named(X16) & named(Y17) & ((?[Y18 : obj] : (p_s(X16, Y18) & (?[Y19 : obj] : (p_r(Y18, Y19) & p_r(Y19, Y19))))) & (![Y20 : obj, Y21 : obj] : ((p_s(X16, Y20) & (?[Y22 : obj] : (p_r(Y20, Y22) & p_r(Y22, Y22))) & p_s(X16, Y21) & (?[Y23 : obj] : (p_r(Y21, Y23) & p_r(Y23, Y23)))) => ((Y20 = Y21))))) & ((?[Y24 : obj] : (p_s(Y17, Y24) & (?[Y25 : obj] : (p_r(Y24, Y25) & p_r(Y25, Y25))))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y17, Y26) & (?[Y28 : obj] : (p_r(Y26, Y28) & p_r(Y28, Y28))) & p_s(Y17, Y27) & (?[Y29 : obj] : (p_r(Y27, Y29) & p_r(Y29, Y29)))) => ((Y26 = Y27))))) & named(Z30) & p_r(Z30, X16) & p_r(Z30, Y17) & dp_d(X16, W31) & dp_d(Y17, W31)) => (X16 = Y17)))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
