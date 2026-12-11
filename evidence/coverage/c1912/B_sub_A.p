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
tff(ax_1, axiom, (![X1 : obj] : ~(p_r(X1, X1) & (?[Y2 : obj] : (p_s(Y2, X1) & $false))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => p_r(X3, Y4)))).
tff(ax_3, axiom, (![X5 : obj] : p_s(X5, X5))).
tff(ax_4, axiom, (![X6 : obj, V7 : dat] : (dp_d(X6, V7) <=> $false))).
tff(ax_5, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => ((?[Y10 : obj, Y11 : obj] : (p_r(X8, Y10) & ((?[Y12 : obj, Y13 : obj] : (p_s(Y12, Y10) & p_r(Y12, i_a) & p_s(Y13, Y10) & p_r(Y13, i_a) & (Y12 != Y13))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, Y10) & p_r(Y14, i_a) & p_s(Y15, Y10) & p_r(Y15, i_a) & p_s(Y16, Y10) & p_r(Y16, i_a)) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & p_r(X8, Y11) & ((?[Y17 : obj, Y18 : obj] : (p_s(Y17, Y11) & p_r(Y17, i_a) & p_s(Y18, Y11) & p_r(Y18, i_a) & (Y17 != Y18))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y19, Y11) & p_r(Y19, i_a) & p_s(Y20, Y11) & p_r(Y20, i_a) & p_s(Y21, Y11) & p_r(Y21, i_a)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) & (Y10 != Y11))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(X8, Y22) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y25, Y22) & p_r(Y25, i_a) & p_s(Y26, Y22) & p_r(Y26, i_a) & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, Y22) & p_r(Y27, i_a) & p_s(Y28, Y22) & p_r(Y28, i_a) & p_s(Y29, Y22) & p_r(Y29, i_a)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & p_r(X8, Y23) & ((?[Y30 : obj, Y31 : obj] : (p_s(Y30, Y23) & p_r(Y30, i_a) & p_s(Y31, Y23) & p_r(Y31, i_a) & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y32, Y23) & p_r(Y32, i_a) & p_s(Y33, Y23) & p_r(Y33, i_a) & p_s(Y34, Y23) & p_r(Y34, i_a)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) & p_r(X8, Y24) & ((?[Y35 : obj, Y36 : obj] : (p_s(Y35, Y24) & p_r(Y35, i_a) & p_s(Y36, Y24) & p_r(Y36, i_a) & (Y35 != Y36))) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_s(Y37, Y24) & p_r(Y37, i_a) & p_s(Y38, Y24) & p_r(Y38, i_a) & p_s(Y39, Y24) & p_r(Y39, i_a)) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39)))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))))))).
tff(ax_6, axiom, (![X40 : obj, Y41 : obj, Z54 : obj, W55 : dat] : ((named(X40) & named(Y41) & ($true & (![Y42 : obj] : ~(p_s(X40, Y42) & ((?[Y43 : obj, Y44 : obj] : (p_s(Y43, Y42) & p_r(Y43, i_a) & p_s(Y44, Y42) & p_r(Y44, i_a) & (Y43 != Y44))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_s(Y45, Y42) & p_r(Y45, i_a) & p_s(Y46, Y42) & p_r(Y46, i_a) & p_s(Y47, Y42) & p_r(Y47, i_a)) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47)))))))) & ($true & (![Y48 : obj] : ~(p_s(Y41, Y48) & ((?[Y49 : obj, Y50 : obj] : (p_s(Y49, Y48) & p_r(Y49, i_a) & p_s(Y50, Y48) & p_r(Y50, i_a) & (Y49 != Y50))) & (![Y51 : obj, Y52 : obj, Y53 : obj] : ((p_s(Y51, Y48) & p_r(Y51, i_a) & p_s(Y52, Y48) & p_r(Y52, i_a) & p_s(Y53, Y48) & p_r(Y53, i_a)) => ((Y51 = Y52) | (Y51 = Y53) | (Y52 = Y53)))))))) & named(Z54) & p_s(X40, Z54) & p_s(Y41, Z54) & dp_d(X40, W55) & dp_d(Y41, W55)) => (X40 = Y41)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
