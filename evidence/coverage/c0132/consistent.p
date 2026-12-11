% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : ($false => (![V3 : dat] : ($false => (~(dt_string(V3)))))))).
tff(ax_2, axiom, (![V4 : dat] : (dt_def_dt(V4) <=> (((V4 = lit_int_0)) & (dt_integer(V4) & dt_int_le0(V4)))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z13 : obj] : ((named(X5) & named(Y6) & (![Y7 : obj] : ~(p_s(Y7, X5) & (?[Y8 : obj, Y9 : obj] : (p_r(Y7, Y8) & $false & p_r(Y7, Y9) & $false & (Y8 != Y9))))) & (![Y10 : obj] : ~(p_s(Y10, Y6) & (?[Y11 : obj, Y12 : obj] : (p_r(Y10, Y11) & $false & p_r(Y10, Y12) & $false & (Y11 != Y12))))) & named(Z13) & p_s(X5, Z13) & p_s(Y6, Z13)) => (X5 = Y6)))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj, Z28 : obj] : ((named(X14) & named(Y15) & ((?[Y16 : obj] : (p_r(Y16, X14) & (?[Y17 : obj] : (p_r(Y16, Y17) & p_r(Y17, i_a))))) & (![Y18 : obj, Y19 : obj] : ((p_r(Y18, X14) & (?[Y20 : obj] : (p_r(Y18, Y20) & p_r(Y20, i_a))) & p_r(Y19, X14) & (?[Y21 : obj] : (p_r(Y19, Y21) & p_r(Y21, i_a)))) => ((Y18 = Y19))))) & ((?[Y22 : obj] : (p_r(Y22, Y15) & (?[Y23 : obj] : (p_r(Y22, Y23) & p_r(Y23, i_a))))) & (![Y24 : obj, Y25 : obj] : ((p_r(Y24, Y15) & (?[Y26 : obj] : (p_r(Y24, Y26) & p_r(Y26, i_a))) & p_r(Y25, Y15) & (?[Y27 : obj] : (p_r(Y25, Y27) & p_r(Y27, i_a)))) => ((Y24 = Y25))))) & named(Z28) & p_r(Z28, X14) & p_r(Z28, Y15)) => (X14 = Y15)))).
tff(ax_5, axiom, (![X29 : obj, Y30 : obj, Z39 : obj] : ((named(X29) & named(Y30) & ($true & (![Y31 : obj] : ~(p_s(X29, Y31) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y31, Y32) & $false & p_r(Y31, Y33) & $false & p_r(Y31, Y34) & $false) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))))) & ($true & (![Y35 : obj] : ~(p_s(Y30, Y35) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y35, Y36) & $false & p_r(Y35, Y37) & $false & p_r(Y35, Y38) & $false) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))))) & named(Z39) & $true & $true) => (X29 = Y30)))).
tff(ax_6, axiom, $false).
