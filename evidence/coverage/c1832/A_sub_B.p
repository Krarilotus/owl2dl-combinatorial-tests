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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => ($true & (![Y3 : obj] : ~(p_r(Y2, Y3) & (~(p_s(Y3, Y3))))))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => p_s(X4, Y5)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z44 : obj] : ((named(X6) & named(Y7) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(X6, Y8) & ((?[Y11 : obj, Y12 : obj] : (p_r(Y11, Y8) & p_r(Y11, i_b) & p_r(Y12, Y8) & p_r(Y12, i_b) & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y13, Y8) & p_r(Y13, i_b) & p_r(Y14, Y8) & p_r(Y14, i_b) & p_r(Y15, Y8) & p_r(Y15, i_b)) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & p_r(X6, Y9) & ((?[Y16 : obj, Y17 : obj] : (p_r(Y16, Y9) & p_r(Y16, i_b) & p_r(Y17, Y9) & p_r(Y17, i_b) & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y9) & p_r(Y18, i_b) & p_r(Y19, Y9) & p_r(Y19, i_b) & p_r(Y20, Y9) & p_r(Y20, i_b)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & p_r(X6, Y10) & ((?[Y21 : obj, Y22 : obj] : (p_r(Y21, Y10) & p_r(Y21, i_b) & p_r(Y22, Y10) & p_r(Y22, i_b) & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, Y10) & p_r(Y23, i_b) & p_r(Y24, Y10) & p_r(Y24, i_b) & p_r(Y25, Y10) & p_r(Y25, i_b)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y7, Y26) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y29, Y26) & p_r(Y29, i_b) & p_r(Y30, Y26) & p_r(Y30, i_b) & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y31, Y26) & p_r(Y31, i_b) & p_r(Y32, Y26) & p_r(Y32, i_b) & p_r(Y33, Y26) & p_r(Y33, i_b)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_r(Y7, Y27) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y34, Y27) & p_r(Y34, i_b) & p_r(Y35, Y27) & p_r(Y35, i_b) & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y36, Y27) & p_r(Y36, i_b) & p_r(Y37, Y27) & p_r(Y37, i_b) & p_r(Y38, Y27) & p_r(Y38, i_b)) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) & p_r(Y7, Y28) & ((?[Y39 : obj, Y40 : obj] : (p_r(Y39, Y28) & p_r(Y39, i_b) & p_r(Y40, Y28) & p_r(Y40, i_b) & (Y39 != Y40))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_r(Y41, Y28) & p_r(Y41, i_b) & p_r(Y42, Y28) & p_r(Y42, i_b) & p_r(Y43, Y28) & p_r(Y43, i_b)) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43)))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & named(Z44) & p_r(X6, Z44) & p_r(Y7, Z44)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X45 : obj, Y46 : obj, Z47 : obj] : ((named(X45) & named(Y46) & (p_s(i_a, X45) & ((X45 = i_b))) & (p_s(i_a, Y46) & ((Y46 = i_b))) & named(Z47) & $true & $true) => (X45 = Y46)))).
tff(ax_5, axiom, ~(dp_d(i_a, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
