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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (c_B(X1) | (![Y2 : obj] : ($true => ((Y2 = i_a)))))))).
tff(ax_2, axiom, (![X3 : obj] : ~(c_B(X3) & (![Y4 : obj] : ($true => ((Y4 = i_a))))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($false <=> $false))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : ($false => (![Y9 : obj, Y10 : obj] : ((p_s(Y9, Y8) & (![Y11 : obj, Y12 : obj] : ((p_s(Y9, Y11) & $true & p_s(Y9, Y12) & $true) => ((Y11 = Y12)))) & p_s(Y10, Y8) & (![Y13 : obj, Y14 : obj] : ((p_s(Y10, Y13) & $true & p_s(Y10, Y14) & $true) => ((Y13 = Y14))))) => ((Y9 = Y10))))))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z17 : obj] : (($true & $true) => $true))).
tff(ax_6, axiom, (![X18 : obj, Y19 : obj, W28 : dat] : ((named(X18) & named(Y19) & (?[Y20 : obj, Y21 : obj] : (p_r(Y20, X18) & (?[Y22 : obj] : ($true & $false)) & p_r(Y21, X18) & (?[Y23 : obj] : ($true & $false)) & (Y20 != Y21))) & (?[Y24 : obj, Y25 : obj] : (p_r(Y24, Y19) & (?[Y26 : obj] : ($true & $false)) & p_r(Y25, Y19) & (?[Y27 : obj] : ($true & $false)) & (Y24 != Y25))) & dp_d(X18, W28) & dp_d(Y19, W28)) => (X18 = Y19)))).
tff(ax_7, axiom, (![X29 : obj, Y30 : obj, Z55 : obj] : ((named(X29) & named(Y30) & ((?[Y31 : obj] : (p_r(X29, Y31) & ((?[Y32 : obj] : (p_r(Y31, Y32) & p_r(Y32, Y32))) & (![Y33 : obj, Y34 : obj] : ((p_r(Y31, Y33) & p_r(Y33, Y33) & p_r(Y31, Y34) & p_r(Y34, Y34)) => ((Y33 = Y34))))))) & (![Y35 : obj, Y36 : obj] : ((p_r(X29, Y35) & ((?[Y37 : obj] : (p_r(Y35, Y37) & p_r(Y37, Y37))) & (![Y38 : obj, Y39 : obj] : ((p_r(Y35, Y38) & p_r(Y38, Y38) & p_r(Y35, Y39) & p_r(Y39, Y39)) => ((Y38 = Y39))))) & p_r(X29, Y36) & ((?[Y40 : obj] : (p_r(Y36, Y40) & p_r(Y40, Y40))) & (![Y41 : obj, Y42 : obj] : ((p_r(Y36, Y41) & p_r(Y41, Y41) & p_r(Y36, Y42) & p_r(Y42, Y42)) => ((Y41 = Y42)))))) => ((Y35 = Y36))))) & ((?[Y43 : obj] : (p_r(Y30, Y43) & ((?[Y44 : obj] : (p_r(Y43, Y44) & p_r(Y44, Y44))) & (![Y45 : obj, Y46 : obj] : ((p_r(Y43, Y45) & p_r(Y45, Y45) & p_r(Y43, Y46) & p_r(Y46, Y46)) => ((Y45 = Y46))))))) & (![Y47 : obj, Y48 : obj] : ((p_r(Y30, Y47) & ((?[Y49 : obj] : (p_r(Y47, Y49) & p_r(Y49, Y49))) & (![Y50 : obj, Y51 : obj] : ((p_r(Y47, Y50) & p_r(Y50, Y50) & p_r(Y47, Y51) & p_r(Y51, Y51)) => ((Y50 = Y51))))) & p_r(Y30, Y48) & ((?[Y52 : obj] : (p_r(Y48, Y52) & p_r(Y52, Y52))) & (![Y53 : obj, Y54 : obj] : ((p_r(Y48, Y53) & p_r(Y53, Y53) & p_r(Y48, Y54) & p_r(Y54, Y54)) => ((Y53 = Y54)))))) => ((Y47 = Y48))))) & named(Z55) & p_s(X29, Z55) & p_s(Y30, Z55)) => (X29 = Y30)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
