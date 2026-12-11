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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => ($true & (![Y3 : obj] : ~(p_r(X1, Y3) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_s(Y4, Y3) & c_A(Y4) & p_s(Y5, Y3) & c_A(Y5) & p_s(Y6, Y3) & c_A(Y6)) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))))))).
tff(ax_2, axiom, (![X7 : obj, X8 : obj, Y9 : obj] : ((p_s(Y9, X7) & p_s(Y9, X8)) => (X7 = X8)))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj, Z48 : obj] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(X10, Y12) & ((?[Y15 : obj, Y16 : obj] : (p_s(Y12, Y15) & $true & p_s(Y12, Y16) & $true & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y12, Y17) & $true & p_s(Y12, Y18) & $true & p_s(Y12, Y19) & $true) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & p_r(X10, Y13) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y13, Y20) & $true & p_s(Y13, Y21) & $true & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y13, Y22) & $true & p_s(Y13, Y23) & $true & p_s(Y13, Y24) & $true) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & p_r(X10, Y14) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y14, Y25) & $true & p_s(Y14, Y26) & $true & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y14, Y27) & $true & p_s(Y14, Y28) & $true & p_s(Y14, Y29) & $true) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y11, Y30) & ((?[Y33 : obj, Y34 : obj] : (p_s(Y30, Y33) & $true & p_s(Y30, Y34) & $true & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y30, Y35) & $true & p_s(Y30, Y36) & $true & p_s(Y30, Y37) & $true) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & p_r(Y11, Y31) & ((?[Y38 : obj, Y39 : obj] : (p_s(Y31, Y38) & $true & p_s(Y31, Y39) & $true & (Y38 != Y39))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(Y31, Y40) & $true & p_s(Y31, Y41) & $true & p_s(Y31, Y42) & $true) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & p_r(Y11, Y32) & ((?[Y43 : obj, Y44 : obj] : (p_s(Y32, Y43) & $true & p_s(Y32, Y44) & $true & (Y43 != Y44))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_s(Y32, Y45) & $true & p_s(Y32, Y46) & $true & p_s(Y32, Y47) & $true) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47)))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & named(Z48) & p_r(Z48, X10) & p_r(Z48, Y11)) => (X10 = Y11)))).
tff(ax_4, axiom, (![X49 : obj, Y50 : obj, Z51 : obj, W52 : dat] : ((named(X49) & named(Y50) & ($false | $false) & ($false | $false) & named(Z51) & p_r(X49, Z51) & p_r(Y50, Z51) & dp_d(X49, W52) & dp_d(Y50, W52)) => (X49 = Y50)))).
tff(ax_5, axiom, (![Y53 : obj] : (p_s(Y53, i_a) => (?[Y54 : obj, Y55 : obj] : (p_r(Y53, Y54) & dp_d(Y54, lit_int_0) & p_r(Y53, Y55) & dp_d(Y55, lit_int_0) & (Y54 != Y55)))))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
