% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj] : (((?[Y2 : obj] : (p_r(X1, Y2) & p_s(Y2, Y2))) & (![Y3 : obj, Y4 : obj] : ((p_r(X1, Y3) & p_s(Y3, Y3) & p_r(X1, Y4) & p_s(Y4, Y4)) => ((Y3 = Y4))))) <=> p_s(X1, X1)))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) <=> p_r(X5, Y6)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_r(Y8, X7) => (![Y9 : obj] : ($true => (?[Y10 : obj, Y11 : obj] : (p_r(Y10, Y9) & p_r(Y10, i_b) & p_r(Y11, Y9) & p_r(Y11, i_b) & (Y10 != Y11)))))))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj] : (p_r(Y13, X12) => ~(p_r(X12, Y13))))).
tff(ax_5, axiom, ((?[Y14 : obj, Y15 : obj] : (p_s(Y14, i_b) & ((?[Y16 : obj, Y17 : obj] : (p_s(Y14, Y16) & p_r(Y16, Y16) & p_s(Y14, Y17) & p_r(Y17, Y17) & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y14, Y18) & p_r(Y18, Y18) & p_s(Y14, Y19) & p_r(Y19, Y19) & p_s(Y14, Y20) & p_r(Y20, Y20)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & p_s(Y15, i_b) & ((?[Y21 : obj, Y22 : obj] : (p_s(Y15, Y21) & p_r(Y21, Y21) & p_s(Y15, Y22) & p_r(Y22, Y22) & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y15, Y23) & p_r(Y23, Y23) & p_s(Y15, Y24) & p_r(Y24, Y24) & p_s(Y15, Y25) & p_r(Y25, Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & (Y14 != Y15))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y26, i_b) & ((?[Y29 : obj, Y30 : obj] : (p_s(Y26, Y29) & p_r(Y29, Y29) & p_s(Y26, Y30) & p_r(Y30, Y30) & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y26, Y31) & p_r(Y31, Y31) & p_s(Y26, Y32) & p_r(Y32, Y32) & p_s(Y26, Y33) & p_r(Y33, Y33)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_s(Y27, i_b) & ((?[Y34 : obj, Y35 : obj] : (p_s(Y27, Y34) & p_r(Y34, Y34) & p_s(Y27, Y35) & p_r(Y35, Y35) & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y27, Y36) & p_r(Y36, Y36) & p_s(Y27, Y37) & p_r(Y37, Y37) & p_s(Y27, Y38) & p_r(Y38, Y38)) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) & p_s(Y28, i_b) & ((?[Y39 : obj, Y40 : obj] : (p_s(Y28, Y39) & p_r(Y39, Y39) & p_s(Y28, Y40) & p_r(Y40, Y40) & (Y39 != Y40))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_s(Y28, Y41) & p_r(Y41, Y41) & p_s(Y28, Y42) & p_r(Y42, Y42) & p_s(Y28, Y43) & p_r(Y43, Y43)) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43)))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))))).
tff(ax_6, axiom, $false).
