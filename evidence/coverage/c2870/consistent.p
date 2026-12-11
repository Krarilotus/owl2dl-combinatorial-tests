% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => (?[Y3 : obj, Y4 : obj] : (p_r(Y3, X1) & (?[Y5 : obj] : ($false & p_r(Y5, Y5))) & p_r(Y4, X1) & (?[Y6 : obj] : ($false & p_r(Y6, Y6))) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_s(Y8, X7) => (?[Y9 : obj, Y10 : obj] : (p_s(Y9, X7) & ((?[Y11 : obj] : (p_s(Y11, Y9) & p_s(i_a, Y11))) & (![Y12 : obj, Y13 : obj] : ((p_s(Y12, Y9) & p_s(i_a, Y12) & p_s(Y13, Y9) & p_s(i_a, Y13)) => ((Y12 = Y13))))) & p_s(Y10, X7) & ((?[Y14 : obj] : (p_s(Y14, Y10) & p_s(i_a, Y14))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, Y10) & p_s(i_a, Y15) & p_s(Y16, Y10) & p_s(i_a, Y16)) => ((Y15 = Y16))))) & (Y9 != Y10)))))).
tff(ax_3, axiom, (![X17 : obj] : ~(p_r(X17, X17)))).
tff(ax_4, axiom, ((?[Y18 : obj, Y19 : obj] : (p_r(Y18, i_a) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y18, Y20) & $false & p_s(Y18, Y21) & $false & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y18, Y22) & $false & p_s(Y18, Y23) & $false & p_s(Y18, Y24) & $false) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & p_r(Y19, i_a) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y19, Y25) & $false & p_s(Y19, Y26) & $false & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y19, Y27) & $false & p_s(Y19, Y28) & $false & p_s(Y19, Y29) & $false) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & (Y18 != Y19))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, i_a) & ((?[Y33 : obj, Y34 : obj] : (p_s(Y30, Y33) & $false & p_s(Y30, Y34) & $false & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y30, Y35) & $false & p_s(Y30, Y36) & $false & p_s(Y30, Y37) & $false) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & p_r(Y31, i_a) & ((?[Y38 : obj, Y39 : obj] : (p_s(Y31, Y38) & $false & p_s(Y31, Y39) & $false & (Y38 != Y39))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(Y31, Y40) & $false & p_s(Y31, Y41) & $false & p_s(Y31, Y42) & $false) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & p_r(Y32, i_a) & ((?[Y43 : obj, Y44 : obj] : (p_s(Y32, Y43) & $false & p_s(Y32, Y44) & $false & (Y43 != Y44))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_s(Y32, Y45) & $false & p_s(Y32, Y46) & $false & p_s(Y32, Y47) & $false) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47)))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))))).
tff(ax_5, axiom, ~(p_r(i_a, i_a))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_0))).
