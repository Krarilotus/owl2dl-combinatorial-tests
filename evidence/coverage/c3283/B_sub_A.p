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
tff(ax_1, axiom, (![X1 : obj] : ~(p_s(i_b, X1) & (?[Y2 : obj] : (p_r(X1, Y2) & $false))))).
tff(ax_2, axiom, (![X3 : obj, X4 : obj, X5 : obj] : ((p_s(X4, X3) & p_s(X5, X4)) => $true))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_r(X6, Y7) => (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(X6, Y8) & (![Y11 : obj, Y12 : obj] : ((p_r(Y11, Y8) & $true & p_r(Y12, Y8) & $true) => ((Y11 = Y12)))) & p_r(X6, Y9) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, Y9) & $true & p_r(Y14, Y9) & $true) => ((Y13 = Y14)))) & p_r(X6, Y10) & (![Y15 : obj, Y16 : obj] : ((p_r(Y15, Y10) & $true & p_r(Y16, Y10) & $true) => ((Y15 = Y16))))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))))).
tff(ax_4, axiom, (![X17 : obj] : ~(p_r(X17, X17)))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, W56 : dat] : ((named(X18) & named(Y19) & ((?[Y20 : obj] : (p_s(Y20, X18) & ((?[Y21 : obj, Y22 : obj] : (p_s(Y20, Y21) & ((Y21 = i_a) | (Y21 = i_b)) & p_s(Y20, Y22) & ((Y22 = i_a) | (Y22 = i_b)) & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y20, Y23) & ((Y23 = i_a) | (Y23 = i_b)) & p_s(Y20, Y24) & ((Y24 = i_a) | (Y24 = i_b)) & p_s(Y20, Y25) & ((Y25 = i_a) | (Y25 = i_b))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y26, X18) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y26, Y28) & ((Y28 = i_a) | (Y28 = i_b)) & p_s(Y26, Y29) & ((Y29 = i_a) | (Y29 = i_b)) & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y26, Y30) & ((Y30 = i_a) | (Y30 = i_b)) & p_s(Y26, Y31) & ((Y31 = i_a) | (Y31 = i_b)) & p_s(Y26, Y32) & ((Y32 = i_a) | (Y32 = i_b))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & p_s(Y27, X18) & ((?[Y33 : obj, Y34 : obj] : (p_s(Y27, Y33) & ((Y33 = i_a) | (Y33 = i_b)) & p_s(Y27, Y34) & ((Y34 = i_a) | (Y34 = i_b)) & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y27, Y35) & ((Y35 = i_a) | (Y35 = i_b)) & p_s(Y27, Y36) & ((Y36 = i_a) | (Y36 = i_b)) & p_s(Y27, Y37) & ((Y37 = i_a) | (Y37 = i_b))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37)))))) => ((Y26 = Y27))))) & ((?[Y38 : obj] : (p_s(Y38, Y19) & ((?[Y39 : obj, Y40 : obj] : (p_s(Y38, Y39) & ((Y39 = i_a) | (Y39 = i_b)) & p_s(Y38, Y40) & ((Y40 = i_a) | (Y40 = i_b)) & (Y39 != Y40))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_s(Y38, Y41) & ((Y41 = i_a) | (Y41 = i_b)) & p_s(Y38, Y42) & ((Y42 = i_a) | (Y42 = i_b)) & p_s(Y38, Y43) & ((Y43 = i_a) | (Y43 = i_b))) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43))))))) & (![Y44 : obj, Y45 : obj] : ((p_s(Y44, Y19) & ((?[Y46 : obj, Y47 : obj] : (p_s(Y44, Y46) & ((Y46 = i_a) | (Y46 = i_b)) & p_s(Y44, Y47) & ((Y47 = i_a) | (Y47 = i_b)) & (Y46 != Y47))) & (![Y48 : obj, Y49 : obj, Y50 : obj] : ((p_s(Y44, Y48) & ((Y48 = i_a) | (Y48 = i_b)) & p_s(Y44, Y49) & ((Y49 = i_a) | (Y49 = i_b)) & p_s(Y44, Y50) & ((Y50 = i_a) | (Y50 = i_b))) => ((Y48 = Y49) | (Y48 = Y50) | (Y49 = Y50))))) & p_s(Y45, Y19) & ((?[Y51 : obj, Y52 : obj] : (p_s(Y45, Y51) & ((Y51 = i_a) | (Y51 = i_b)) & p_s(Y45, Y52) & ((Y52 = i_a) | (Y52 = i_b)) & (Y51 != Y52))) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_s(Y45, Y53) & ((Y53 = i_a) | (Y53 = i_b)) & p_s(Y45, Y54) & ((Y54 = i_a) | (Y54 = i_b)) & p_s(Y45, Y55) & ((Y55 = i_a) | (Y55 = i_b))) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55)))))) => ((Y44 = Y45))))) & dp_d(X18, W56) & dp_d(Y19, W56)) => (X18 = Y19)))).
tff(ax_6, axiom, (c_B(i_a) & p_r(i_b, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
