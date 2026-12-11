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
tff(ax_1, axiom, (![X1 : obj] : (dp_d(X1, lit_int_0) <=> (![Y2 : obj] : (p_s(Y2, X1) => c_A(Y2)))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (?[Y5 : obj, Y6 : obj] : (p_s(X3, Y5) & (?[Y7 : obj, Y8 : obj] : (p_r(Y5, Y7) & ((Y7 = i_b)) & p_r(Y5, Y8) & ((Y8 = i_b)) & (Y7 != Y8))) & p_s(X3, Y6) & (?[Y9 : obj, Y10 : obj] : (p_r(Y6, Y9) & ((Y9 = i_b)) & p_r(Y6, Y10) & ((Y10 = i_b)) & (Y9 != Y10))) & (Y5 != Y6)))))).
tff(ax_3, axiom, (![X11 : obj, X12 : obj, Y13 : obj] : ((p_r(Y13, X11) & p_r(Y13, X12)) => (X11 = X12)))).
tff(ax_4, axiom, (![V14 : dat] : (dt_def_dt(V14) <=> ((dt_integer(V14) & dt_int_ge1(V14)) & $true)))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z29 : obj] : ((named(X15) & named(Y16) & (?[Y17 : obj, Y18 : obj] : (p_r(X15, Y17) & (![Y19 : obj, Y20 : obj] : ((p_s(Y17, Y19) & p_r(Y19, Y19) & p_s(Y17, Y20) & p_r(Y20, Y20)) => ((Y19 = Y20)))) & p_r(X15, Y18) & (![Y21 : obj, Y22 : obj] : ((p_s(Y18, Y21) & p_r(Y21, Y21) & p_s(Y18, Y22) & p_r(Y22, Y22)) => ((Y21 = Y22)))) & (Y17 != Y18))) & (?[Y23 : obj, Y24 : obj] : (p_r(Y16, Y23) & (![Y25 : obj, Y26 : obj] : ((p_s(Y23, Y25) & p_r(Y25, Y25) & p_s(Y23, Y26) & p_r(Y26, Y26)) => ((Y25 = Y26)))) & p_r(Y16, Y24) & (![Y27 : obj, Y28 : obj] : ((p_s(Y24, Y27) & p_r(Y27, Y27) & p_s(Y24, Y28) & p_r(Y28, Y28)) => ((Y27 = Y28)))) & (Y23 != Y24))) & named(Z29) & p_r(Z29, X15) & p_r(Z29, Y16)) => (X15 = Y16)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
