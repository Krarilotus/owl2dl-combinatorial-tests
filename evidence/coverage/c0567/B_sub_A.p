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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (?[Y3 : obj] : (p_s(Y3, Y2) & (?[Y4 : obj, Y5 : obj] : (p_r(Y3, Y4) & p_s(Y4, Y4) & p_r(Y3, Y5) & p_s(Y5, Y5) & (Y4 != Y5)))))))).
tff(ax_2, axiom, (![X6 : obj] : ~(p_r(X6, X6)))).
tff(ax_3, axiom, (![V7 : dat] : (dt_def_dt(V7) <=> ((dt_integer(V7) & dt_int_le0(V7)) | $true)))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z30 : obj] : ((named(X8) & named(Y9) & ((?[Y10 : obj, Y11 : obj] : (p_s(Y10, X8) & (?[Y12 : obj] : (p_s(Y10, Y12) & p_r(i_a, Y12))) & p_s(Y11, X8) & (?[Y13 : obj] : (p_s(Y11, Y13) & p_r(i_a, Y13))) & (Y10 != Y11))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, X8) & (?[Y17 : obj] : (p_s(Y14, Y17) & p_r(i_a, Y17))) & p_s(Y15, X8) & (?[Y18 : obj] : (p_s(Y15, Y18) & p_r(i_a, Y18))) & p_s(Y16, X8) & (?[Y19 : obj] : (p_s(Y16, Y19) & p_r(i_a, Y19)))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y20, Y9) & (?[Y22 : obj] : (p_s(Y20, Y22) & p_r(i_a, Y22))) & p_s(Y21, Y9) & (?[Y23 : obj] : (p_s(Y21, Y23) & p_r(i_a, Y23))) & (Y20 != Y21))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, Y9) & (?[Y27 : obj] : (p_s(Y24, Y27) & p_r(i_a, Y27))) & p_s(Y25, Y9) & (?[Y28 : obj] : (p_s(Y25, Y28) & p_r(i_a, Y28))) & p_s(Y26, Y9) & (?[Y29 : obj] : (p_s(Y26, Y29) & p_r(i_a, Y29)))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) & named(Z30) & p_r(Z30, X8) & p_r(Z30, Y9)) => (X8 = Y9)))).
tff(ax_5, axiom, (?[Y31 : obj, Y32 : obj] : (p_r(i_b, Y31) & ((?[V33 : dat] : (dp_d(Y31, V33) & dt_string(V33))) & (![V34 : dat, V35 : dat] : ((dp_d(Y31, V34) & dt_string(V34) & dp_d(Y31, V35) & dt_string(V35)) => ((V34 = V35))))) & p_r(i_b, Y32) & ((?[V36 : dat] : (dp_d(Y32, V36) & dt_string(V36))) & (![V37 : dat, V38 : dat] : ((dp_d(Y32, V37) & dt_string(V37) & dp_d(Y32, V38) & dt_string(V38)) => ((V37 = V38))))) & (Y31 != Y32)))).
tff(ax_6, axiom, dp_d(i_a, lit_int_1)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
