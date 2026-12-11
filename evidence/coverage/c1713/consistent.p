% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj] : ~((![Y2 : obj] : (p_s(Y2, X1) => c_B(Y2))) & ((X1 = i_b))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => (p_r(X3, i_a) & $true)))).
tff(ax_3, axiom, (![X5 : obj] : ~(p_r(X5, X5)))).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj, Z16 : obj] : ((named(X6) & named(Y7) & (![Y8 : obj, Y9 : obj] : ((p_s(X6, Y8) & (![Y10 : obj] : ($true => p_s(Y10, Y10))) & p_s(X6, Y9) & (![Y11 : obj] : ($true => p_s(Y11, Y11)))) => ((Y8 = Y9)))) & (![Y12 : obj, Y13 : obj] : ((p_s(Y7, Y12) & (![Y14 : obj] : ($true => p_s(Y14, Y14))) & p_s(Y7, Y13) & (![Y15 : obj] : ($true => p_s(Y15, Y15)))) => ((Y12 = Y13)))) & named(Z16) & p_s(X6, Z16) & p_s(Y7, Z16)) => (X6 = Y7)))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj, Z49 : obj] : ((named(X17) & named(Y18) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y19, X17) & (?[Y21 : obj, Y22 : obj] : (p_r(Y19, Y21) & dp_d(Y21, lit_int_1) & p_r(Y19, Y22) & dp_d(Y22, lit_int_1) & (Y21 != Y22))) & p_r(Y20, X17) & (?[Y23 : obj, Y24 : obj] : (p_r(Y20, Y23) & dp_d(Y23, lit_int_1) & p_r(Y20, Y24) & dp_d(Y24, lit_int_1) & (Y23 != Y24))) & (Y19 != Y20))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, X17) & (?[Y28 : obj, Y29 : obj] : (p_r(Y25, Y28) & dp_d(Y28, lit_int_1) & p_r(Y25, Y29) & dp_d(Y29, lit_int_1) & (Y28 != Y29))) & p_r(Y26, X17) & (?[Y30 : obj, Y31 : obj] : (p_r(Y26, Y30) & dp_d(Y30, lit_int_1) & p_r(Y26, Y31) & dp_d(Y31, lit_int_1) & (Y30 != Y31))) & p_r(Y27, X17) & (?[Y32 : obj, Y33 : obj] : (p_r(Y27, Y32) & dp_d(Y32, lit_int_1) & p_r(Y27, Y33) & dp_d(Y33, lit_int_1) & (Y32 != Y33)))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y34, Y18) & (?[Y36 : obj, Y37 : obj] : (p_r(Y34, Y36) & dp_d(Y36, lit_int_1) & p_r(Y34, Y37) & dp_d(Y37, lit_int_1) & (Y36 != Y37))) & p_r(Y35, Y18) & (?[Y38 : obj, Y39 : obj] : (p_r(Y35, Y38) & dp_d(Y38, lit_int_1) & p_r(Y35, Y39) & dp_d(Y39, lit_int_1) & (Y38 != Y39))) & (Y34 != Y35))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y40, Y18) & (?[Y43 : obj, Y44 : obj] : (p_r(Y40, Y43) & dp_d(Y43, lit_int_1) & p_r(Y40, Y44) & dp_d(Y44, lit_int_1) & (Y43 != Y44))) & p_r(Y41, Y18) & (?[Y45 : obj, Y46 : obj] : (p_r(Y41, Y45) & dp_d(Y45, lit_int_1) & p_r(Y41, Y46) & dp_d(Y46, lit_int_1) & (Y45 != Y46))) & p_r(Y42, Y18) & (?[Y47 : obj, Y48 : obj] : (p_r(Y42, Y47) & dp_d(Y47, lit_int_1) & p_r(Y42, Y48) & dp_d(Y48, lit_int_1) & (Y47 != Y48)))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & named(Z49) & p_s(Z49, X17) & p_s(Z49, Y18)) => (X17 = Y18)))).
tff(ax_6, axiom, (i_a = i_b)).
