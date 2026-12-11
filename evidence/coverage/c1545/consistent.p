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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => ((?[Y3 : obj, Y4 : obj] : (p_s(Y2, Y3) & ((?[Y5 : obj] : (p_s(Y5, Y3) & $false)) & (![Y6 : obj, Y7 : obj] : ((p_s(Y6, Y3) & $false & p_s(Y7, Y3) & $false) => ((Y6 = Y7))))) & p_s(Y2, Y4) & ((?[Y8 : obj] : (p_s(Y8, Y4) & $false)) & (![Y9 : obj, Y10 : obj] : ((p_s(Y9, Y4) & $false & p_s(Y10, Y4) & $false) => ((Y9 = Y10))))) & (Y3 != Y4))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y2, Y11) & ((?[Y14 : obj] : (p_s(Y14, Y11) & $false)) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, Y11) & $false & p_s(Y16, Y11) & $false) => ((Y15 = Y16))))) & p_s(Y2, Y12) & ((?[Y17 : obj] : (p_s(Y17, Y12) & $false)) & (![Y18 : obj, Y19 : obj] : ((p_s(Y18, Y12) & $false & p_s(Y19, Y12) & $false) => ((Y18 = Y19))))) & p_s(Y2, Y13) & ((?[Y20 : obj] : (p_s(Y20, Y13) & $false)) & (![Y21 : obj, Y22 : obj] : ((p_s(Y21, Y13) & $false & p_s(Y22, Y13) & $false) => ((Y21 = Y22)))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
tff(ax_2, axiom, (![X23 : obj, Y24 : obj] : (p_s(Y24, X23) => ((?[Y25 : obj, Y26 : obj] : (p_r(Y25, Y24) & (?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y25) & p_s(Y27, Y27) & p_r(Y28, Y25) & p_s(Y28, Y28) & (Y27 != Y28))) & p_r(Y26, Y24) & (?[Y29 : obj, Y30 : obj] : (p_r(Y29, Y26) & p_s(Y29, Y29) & p_r(Y30, Y26) & p_s(Y30, Y30) & (Y29 != Y30))) & (Y25 != Y26))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y31, Y24) & (?[Y34 : obj, Y35 : obj] : (p_r(Y34, Y31) & p_s(Y34, Y34) & p_r(Y35, Y31) & p_s(Y35, Y35) & (Y34 != Y35))) & p_r(Y32, Y24) & (?[Y36 : obj, Y37 : obj] : (p_r(Y36, Y32) & p_s(Y36, Y36) & p_r(Y37, Y32) & p_s(Y37, Y37) & (Y36 != Y37))) & p_r(Y33, Y24) & (?[Y38 : obj, Y39 : obj] : (p_r(Y38, Y33) & p_s(Y38, Y38) & p_r(Y39, Y33) & p_s(Y39, Y39) & (Y38 != Y39)))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))))))).
tff(ax_3, axiom, (![X40 : obj] : p_s(X40, X40))).
tff(ax_4, axiom, (![V41 : dat] : (dt_def_dt(V41) <=> (((V41 = lit_int_1)) & $true)))).
tff(ax_5, axiom, (![X42 : obj, Y43 : obj, Z48 : obj] : ((named(X42) & named(Y43) & (![Y44 : obj, Y45 : obj] : ((p_r(X42, Y44) & $true & p_r(X42, Y45) & $true) => ((Y44 = Y45)))) & (![Y46 : obj, Y47 : obj] : ((p_r(Y43, Y46) & $true & p_r(Y43, Y47) & $true) => ((Y46 = Y47)))) & named(Z48) & p_s(X42, Z48) & p_s(Y43, Z48)) => (X42 = Y43)))).
tff(ax_6, axiom, $false).
