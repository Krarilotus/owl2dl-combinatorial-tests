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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : (dp_d(X1, V2) => $true))).
tff(ax_2, axiom, (![V3 : dat] : (dt_def_dt(V3) <=> ((dt_integer(V3) & dt_int_ge1(V3)) & dt_string(V3))))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj, Z30 : obj, W31 : dat] : ((named(X4) & named(Y5) & ((?[Y6 : obj] : (p_s(X4, Y6) & ((?[Y7 : obj] : (p_s(Y7, Y6) & ((Y7 = i_b)))) & (![Y8 : obj, Y9 : obj] : ((p_s(Y8, Y6) & ((Y8 = i_b)) & p_s(Y9, Y6) & ((Y9 = i_b))) => ((Y8 = Y9))))))) & (![Y10 : obj, Y11 : obj] : ((p_s(X4, Y10) & ((?[Y12 : obj] : (p_s(Y12, Y10) & ((Y12 = i_b)))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y13, Y10) & ((Y13 = i_b)) & p_s(Y14, Y10) & ((Y14 = i_b))) => ((Y13 = Y14))))) & p_s(X4, Y11) & ((?[Y15 : obj] : (p_s(Y15, Y11) & ((Y15 = i_b)))) & (![Y16 : obj, Y17 : obj] : ((p_s(Y16, Y11) & ((Y16 = i_b)) & p_s(Y17, Y11) & ((Y17 = i_b))) => ((Y16 = Y17)))))) => ((Y10 = Y11))))) & ((?[Y18 : obj] : (p_s(Y5, Y18) & ((?[Y19 : obj] : (p_s(Y19, Y18) & ((Y19 = i_b)))) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, Y18) & ((Y20 = i_b)) & p_s(Y21, Y18) & ((Y21 = i_b))) => ((Y20 = Y21))))))) & (![Y22 : obj, Y23 : obj] : ((p_s(Y5, Y22) & ((?[Y24 : obj] : (p_s(Y24, Y22) & ((Y24 = i_b)))) & (![Y25 : obj, Y26 : obj] : ((p_s(Y25, Y22) & ((Y25 = i_b)) & p_s(Y26, Y22) & ((Y26 = i_b))) => ((Y25 = Y26))))) & p_s(Y5, Y23) & ((?[Y27 : obj] : (p_s(Y27, Y23) & ((Y27 = i_b)))) & (![Y28 : obj, Y29 : obj] : ((p_s(Y28, Y23) & ((Y28 = i_b)) & p_s(Y29, Y23) & ((Y29 = i_b))) => ((Y28 = Y29)))))) => ((Y22 = Y23))))) & named(Z30) & p_r(Z30, X4) & p_r(Z30, Y5) & dp_d(X4, W31) & dp_d(Y5, W31)) => (X4 = Y5)))).
tff(ax_4, axiom, (![X32 : obj, Y33 : obj, Z42 : obj] : ((named(X32) & named(Y33) & (?[Y34 : obj, Y35 : obj] : (p_s(Y34, X32) & (?[Y36 : obj] : (p_r(Y34, Y36) & p_r(Y36, Y36))) & p_s(Y35, X32) & (?[Y37 : obj] : (p_r(Y35, Y37) & p_r(Y37, Y37))) & (Y34 != Y35))) & (?[Y38 : obj, Y39 : obj] : (p_s(Y38, Y33) & (?[Y40 : obj] : (p_r(Y38, Y40) & p_r(Y40, Y40))) & p_s(Y39, Y33) & (?[Y41 : obj] : (p_r(Y39, Y41) & p_r(Y41, Y41))) & (Y38 != Y39))) & named(Z42) & p_r(Z42, X32) & p_r(Z42, Y33)) => (X32 = Y33)))).
tff(ax_5, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
