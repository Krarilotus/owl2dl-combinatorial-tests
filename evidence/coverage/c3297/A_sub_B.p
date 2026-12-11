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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_r(Y3, X1) & p_r(Y3, X2)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj] : ~(p_s(X4, X4)))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ($false => (((V6 = lit_int_1)) & dt_integer(V6))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z21 : obj, W22 : dat] : ((named(X7) & named(Y8) & ((?[Y9 : obj] : (p_r(Y9, X7) & ($true & (![Y10 : obj] : ~(p_s(Y9, Y10) & p_r(Y10, i_a)))))) & (![Y11 : obj, Y12 : obj] : ((p_r(Y11, X7) & ($true & (![Y13 : obj] : ~(p_s(Y11, Y13) & p_r(Y13, i_a)))) & p_r(Y12, X7) & ($true & (![Y14 : obj] : ~(p_s(Y12, Y14) & p_r(Y14, i_a))))) => ((Y11 = Y12))))) & ((?[Y15 : obj] : (p_r(Y15, Y8) & ($true & (![Y16 : obj] : ~(p_s(Y15, Y16) & p_r(Y16, i_a)))))) & (![Y17 : obj, Y18 : obj] : ((p_r(Y17, Y8) & ($true & (![Y19 : obj] : ~(p_s(Y17, Y19) & p_r(Y19, i_a)))) & p_r(Y18, Y8) & ($true & (![Y20 : obj] : ~(p_s(Y18, Y20) & p_r(Y20, i_a))))) => ((Y17 = Y18))))) & named(Z21) & $true & $true & dp_d(X7, W22) & dp_d(Y8, W22)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, Z55 : obj, W56 : dat] : ((named(X23) & named(Y24) & ((?[Y25 : obj, Y26 : obj] : (p_r(X23, Y25) & (?[Y27 : obj, Y28 : obj] : (p_s(Y25, Y27) & $false & p_s(Y25, Y28) & $false & (Y27 != Y28))) & p_r(X23, Y26) & (?[Y29 : obj, Y30 : obj] : (p_s(Y26, Y29) & $false & p_s(Y26, Y30) & $false & (Y29 != Y30))) & (Y25 != Y26))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(X23, Y31) & (?[Y34 : obj, Y35 : obj] : (p_s(Y31, Y34) & $false & p_s(Y31, Y35) & $false & (Y34 != Y35))) & p_r(X23, Y32) & (?[Y36 : obj, Y37 : obj] : (p_s(Y32, Y36) & $false & p_s(Y32, Y37) & $false & (Y36 != Y37))) & p_r(X23, Y33) & (?[Y38 : obj, Y39 : obj] : (p_s(Y33, Y38) & $false & p_s(Y33, Y39) & $false & (Y38 != Y39)))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & ((?[Y40 : obj, Y41 : obj] : (p_r(Y24, Y40) & (?[Y42 : obj, Y43 : obj] : (p_s(Y40, Y42) & $false & p_s(Y40, Y43) & $false & (Y42 != Y43))) & p_r(Y24, Y41) & (?[Y44 : obj, Y45 : obj] : (p_s(Y41, Y44) & $false & p_s(Y41, Y45) & $false & (Y44 != Y45))) & (Y40 != Y41))) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_r(Y24, Y46) & (?[Y49 : obj, Y50 : obj] : (p_s(Y46, Y49) & $false & p_s(Y46, Y50) & $false & (Y49 != Y50))) & p_r(Y24, Y47) & (?[Y51 : obj, Y52 : obj] : (p_s(Y47, Y51) & $false & p_s(Y47, Y52) & $false & (Y51 != Y52))) & p_r(Y24, Y48) & (?[Y53 : obj, Y54 : obj] : (p_s(Y48, Y53) & $false & p_s(Y48, Y54) & $false & (Y53 != Y54)))) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48))))) & named(Z55) & p_r(Z55, X23) & p_r(Z55, Y24) & dp_d(X23, W56) & dp_d(Y24, W56)) => (X23 = Y24)))).
tff(ax_6, axiom, (![X57 : obj, Y58 : obj, Z63 : obj] : ((named(X57) & named(Y58) & (?[Y59 : obj] : (p_s(X57, Y59) & ($true & (![Y60 : obj] : ~(p_r(Y59, Y60) & dp_d(Y60, lit_int_0)))))) & (?[Y61 : obj] : (p_s(Y58, Y61) & ($true & (![Y62 : obj] : ~(p_r(Y61, Y62) & dp_d(Y62, lit_int_0)))))) & named(Z63) & p_s(Z63, X57) & p_s(Z63, Y58)) => (X57 = Y58)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
