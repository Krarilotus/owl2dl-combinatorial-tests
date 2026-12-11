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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ($true & (![Y2 : obj] : ~(p_s(X1, Y2) & dp_d(Y2, lit_int_1))))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => ((?[Y5 : obj, Y6 : obj] : (p_s(X3, Y5) & $true & p_s(X3, Y6) & $true & (Y5 != Y6))) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(X3, Y7) & $true & p_s(X3, Y8) & $true & p_s(X3, Y9) & $true) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj] : ($true => (?[V12 : dat] : ($false & (~((dt_integer(V12) & dt_int_ge1(V12))))))))).
tff(ax_4, axiom, (![X13 : obj, V14 : dat] : ($false => $true))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z47 : obj] : ((named(X15) & named(Y16) & ((?[Y17 : obj, Y18 : obj] : (p_s(Y17, X15) & (?[Y19 : obj, Y20 : obj] : (p_r(Y19, Y17) & p_r(Y19, i_b) & p_r(Y20, Y17) & p_r(Y20, i_b) & (Y19 != Y20))) & p_s(Y18, X15) & (?[Y21 : obj, Y22 : obj] : (p_r(Y21, Y18) & p_r(Y21, i_b) & p_r(Y22, Y18) & p_r(Y22, i_b) & (Y21 != Y22))) & (Y17 != Y18))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, X15) & (?[Y26 : obj, Y27 : obj] : (p_r(Y26, Y23) & p_r(Y26, i_b) & p_r(Y27, Y23) & p_r(Y27, i_b) & (Y26 != Y27))) & p_s(Y24, X15) & (?[Y28 : obj, Y29 : obj] : (p_r(Y28, Y24) & p_r(Y28, i_b) & p_r(Y29, Y24) & p_r(Y29, i_b) & (Y28 != Y29))) & p_s(Y25, X15) & (?[Y30 : obj, Y31 : obj] : (p_r(Y30, Y25) & p_r(Y30, i_b) & p_r(Y31, Y25) & p_r(Y31, i_b) & (Y30 != Y31)))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & ((?[Y32 : obj, Y33 : obj] : (p_s(Y32, Y16) & (?[Y34 : obj, Y35 : obj] : (p_r(Y34, Y32) & p_r(Y34, i_b) & p_r(Y35, Y32) & p_r(Y35, i_b) & (Y34 != Y35))) & p_s(Y33, Y16) & (?[Y36 : obj, Y37 : obj] : (p_r(Y36, Y33) & p_r(Y36, i_b) & p_r(Y37, Y33) & p_r(Y37, i_b) & (Y36 != Y37))) & (Y32 != Y33))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(Y38, Y16) & (?[Y41 : obj, Y42 : obj] : (p_r(Y41, Y38) & p_r(Y41, i_b) & p_r(Y42, Y38) & p_r(Y42, i_b) & (Y41 != Y42))) & p_s(Y39, Y16) & (?[Y43 : obj, Y44 : obj] : (p_r(Y43, Y39) & p_r(Y43, i_b) & p_r(Y44, Y39) & p_r(Y44, i_b) & (Y43 != Y44))) & p_s(Y40, Y16) & (?[Y45 : obj, Y46 : obj] : (p_r(Y45, Y40) & p_r(Y45, i_b) & p_r(Y46, Y40) & p_r(Y46, i_b) & (Y45 != Y46)))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & named(Z47) & $true & $true) => (X15 = Y16)))).
tff(ax_6, axiom, p_s(i_a, i_b)).
