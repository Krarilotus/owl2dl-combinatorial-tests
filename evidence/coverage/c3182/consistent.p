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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => (![Y3 : obj] : (p_s(Y3, Y2) => (![Y4 : obj] : ($true => p_s(i_a, Y4)))))))).
tff(ax_2, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) <=> $false))).
tff(ax_3, axiom, (![X7 : obj, V8 : dat, V9 : dat] : ((dp_d(X7, V8) & dp_d(X7, V9)) => (V8 = V9)))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z36 : obj, W37 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(X10, Y12) & ((?[Y15 : obj] : (p_r(Y12, Y15) & ((Y15 = i_a)))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y12, Y16) & ((Y16 = i_a)) & p_r(Y12, Y17) & ((Y17 = i_a))) => ((Y16 = Y17))))) & p_r(X10, Y13) & ((?[Y18 : obj] : (p_r(Y13, Y18) & ((Y18 = i_a)))) & (![Y19 : obj, Y20 : obj] : ((p_r(Y13, Y19) & ((Y19 = i_a)) & p_r(Y13, Y20) & ((Y20 = i_a))) => ((Y19 = Y20))))) & p_r(X10, Y14) & ((?[Y21 : obj] : (p_r(Y14, Y21) & ((Y21 = i_a)))) & (![Y22 : obj, Y23 : obj] : ((p_r(Y14, Y22) & ((Y22 = i_a)) & p_r(Y14, Y23) & ((Y23 = i_a))) => ((Y22 = Y23)))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y11, Y24) & ((?[Y27 : obj] : (p_r(Y24, Y27) & ((Y27 = i_a)))) & (![Y28 : obj, Y29 : obj] : ((p_r(Y24, Y28) & ((Y28 = i_a)) & p_r(Y24, Y29) & ((Y29 = i_a))) => ((Y28 = Y29))))) & p_r(Y11, Y25) & ((?[Y30 : obj] : (p_r(Y25, Y30) & ((Y30 = i_a)))) & (![Y31 : obj, Y32 : obj] : ((p_r(Y25, Y31) & ((Y31 = i_a)) & p_r(Y25, Y32) & ((Y32 = i_a))) => ((Y31 = Y32))))) & p_r(Y11, Y26) & ((?[Y33 : obj] : (p_r(Y26, Y33) & ((Y33 = i_a)))) & (![Y34 : obj, Y35 : obj] : ((p_r(Y26, Y34) & ((Y34 = i_a)) & p_r(Y26, Y35) & ((Y35 = i_a))) => ((Y34 = Y35)))))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & named(Z36) & p_s(Z36, X10) & p_s(Z36, Y11) & dp_d(X10, W37) & dp_d(Y11, W37)) => (X10 = Y11)))).
tff(ax_5, axiom, (![X38 : obj, Y39 : obj, Z58 : obj, W59 : dat] : ((named(X38) & named(Y39) & ((?[Y40 : obj] : (p_r(X38, Y40) & (?[Y41 : obj, Y42 : obj] : (p_r(Y41, Y40) & $true & p_r(Y42, Y40) & $true & (Y41 != Y42))))) & (![Y43 : obj, Y44 : obj] : ((p_r(X38, Y43) & (?[Y45 : obj, Y46 : obj] : (p_r(Y45, Y43) & $true & p_r(Y46, Y43) & $true & (Y45 != Y46))) & p_r(X38, Y44) & (?[Y47 : obj, Y48 : obj] : (p_r(Y47, Y44) & $true & p_r(Y48, Y44) & $true & (Y47 != Y48)))) => ((Y43 = Y44))))) & ((?[Y49 : obj] : (p_r(Y39, Y49) & (?[Y50 : obj, Y51 : obj] : (p_r(Y50, Y49) & $true & p_r(Y51, Y49) & $true & (Y50 != Y51))))) & (![Y52 : obj, Y53 : obj] : ((p_r(Y39, Y52) & (?[Y54 : obj, Y55 : obj] : (p_r(Y54, Y52) & $true & p_r(Y55, Y52) & $true & (Y54 != Y55))) & p_r(Y39, Y53) & (?[Y56 : obj, Y57 : obj] : (p_r(Y56, Y53) & $true & p_r(Y57, Y53) & $true & (Y56 != Y57)))) => ((Y52 = Y53))))) & named(Z58) & p_r(X38, Z58) & p_r(Y39, Z58) & dp_d(X38, W59) & dp_d(Y39, W59)) => (X38 = Y39)))).
tff(ax_6, axiom, $false).
