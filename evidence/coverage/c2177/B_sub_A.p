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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X1, X2) & p_r(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj] : ~(p_s(X4, X4)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z9 : obj] : ((named(X5) & named(Y6) & (![V7 : dat] : ($false => ((V7 = lit_int_1)))) & (![V8 : dat] : ($false => ((V8 = lit_int_1)))) & named(Z9) & $true & $true) => (X5 = Y6)))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z48 : obj, W49 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, X10) & ((?[Y15 : obj, Y16 : obj] : (p_r(Y12, Y15) & p_r(Y15, Y15) & p_r(Y12, Y16) & p_r(Y16, Y16) & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y12, Y17) & p_r(Y17, Y17) & p_r(Y12, Y18) & p_r(Y18, Y18) & p_r(Y12, Y19) & p_r(Y19, Y19)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & p_s(Y13, X10) & ((?[Y20 : obj, Y21 : obj] : (p_r(Y13, Y20) & p_r(Y20, Y20) & p_r(Y13, Y21) & p_r(Y21, Y21) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y13, Y22) & p_r(Y22, Y22) & p_r(Y13, Y23) & p_r(Y23, Y23) & p_r(Y13, Y24) & p_r(Y24, Y24)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & p_s(Y14, X10) & ((?[Y25 : obj, Y26 : obj] : (p_r(Y14, Y25) & p_r(Y25, Y25) & p_r(Y14, Y26) & p_r(Y26, Y26) & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y14, Y27) & p_r(Y27, Y27) & p_r(Y14, Y28) & p_r(Y28, Y28) & p_r(Y14, Y29) & p_r(Y29, Y29)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, Y11) & ((?[Y33 : obj, Y34 : obj] : (p_r(Y30, Y33) & p_r(Y33, Y33) & p_r(Y30, Y34) & p_r(Y34, Y34) & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y30, Y35) & p_r(Y35, Y35) & p_r(Y30, Y36) & p_r(Y36, Y36) & p_r(Y30, Y37) & p_r(Y37, Y37)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & p_s(Y31, Y11) & ((?[Y38 : obj, Y39 : obj] : (p_r(Y31, Y38) & p_r(Y38, Y38) & p_r(Y31, Y39) & p_r(Y39, Y39) & (Y38 != Y39))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y31, Y40) & p_r(Y40, Y40) & p_r(Y31, Y41) & p_r(Y41, Y41) & p_r(Y31, Y42) & p_r(Y42, Y42)) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & p_s(Y32, Y11) & ((?[Y43 : obj, Y44 : obj] : (p_r(Y32, Y43) & p_r(Y43, Y43) & p_r(Y32, Y44) & p_r(Y44, Y44) & (Y43 != Y44))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_r(Y32, Y45) & p_r(Y45, Y45) & p_r(Y32, Y46) & p_r(Y46, Y46) & p_r(Y32, Y47) & p_r(Y47, Y47)) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47)))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & named(Z48) & p_s(X10, Z48) & p_s(Y11, Z48) & dp_d(X10, W49) & dp_d(Y11, W49)) => (X10 = Y11)))).
tff(ax_5, axiom, (![X50 : obj, Y51 : obj, Z54 : obj, W55 : dat] : ((named(X50) & named(Y51) & (~((?[V52 : dat] : ($false & $true)))) & (~((?[V53 : dat] : ($false & $true)))) & named(Z54) & $true & $true & dp_d(X50, W55) & dp_d(Y51, W55)) => (X50 = Y51)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
