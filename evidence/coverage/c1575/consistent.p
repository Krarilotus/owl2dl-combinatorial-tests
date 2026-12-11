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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : ($false => (c_A(X1) & dp_d(X1, lit_int_1))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z29 : obj, W30 : dat] : ((named(X3) & named(Y4) & ((?[Y5 : obj] : (p_r(Y5, X3) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y5, Y6) & ((Y6 = i_b)) & p_s(Y5, Y7) & ((Y7 = i_b)) & p_s(Y5, Y8) & ((Y8 = i_b))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))))) & (![Y9 : obj, Y10 : obj] : ((p_r(Y9, X3) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y9, Y11) & ((Y11 = i_b)) & p_s(Y9, Y12) & ((Y12 = i_b)) & p_s(Y9, Y13) & ((Y13 = i_b))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))) & p_r(Y10, X3) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y10, Y14) & ((Y14 = i_b)) & p_s(Y10, Y15) & ((Y15 = i_b)) & p_s(Y10, Y16) & ((Y16 = i_b))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) => ((Y9 = Y10))))) & ((?[Y17 : obj] : (p_r(Y17, Y4) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y17, Y18) & ((Y18 = i_b)) & p_s(Y17, Y19) & ((Y19 = i_b)) & p_s(Y17, Y20) & ((Y20 = i_b))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y4) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y21, Y23) & ((Y23 = i_b)) & p_s(Y21, Y24) & ((Y24 = i_b)) & p_s(Y21, Y25) & ((Y25 = i_b))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & p_r(Y22, Y4) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y22, Y26) & ((Y26 = i_b)) & p_s(Y22, Y27) & ((Y27 = i_b)) & p_s(Y22, Y28) & ((Y28 = i_b))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) => ((Y21 = Y22))))) & named(Z29) & p_r(X3, Z29) & p_r(Y4, Z29) & dp_d(X3, W30) & dp_d(Y4, W30)) => (X3 = Y4)))).
tff(ax_3, axiom, (![X31 : obj, Y32 : obj, Z57 : obj] : ((named(X31) & named(Y32) & ((?[Y33 : obj] : (p_r(X31, Y33) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_s(Y33, Y34) & p_r(Y34, Y34) & p_s(Y33, Y35) & p_r(Y35, Y35) & p_s(Y33, Y36) & p_r(Y36, Y36)) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))))) & (![Y37 : obj, Y38 : obj] : ((p_r(X31, Y37) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(Y37, Y39) & p_r(Y39, Y39) & p_s(Y37, Y40) & p_r(Y40, Y40) & p_s(Y37, Y41) & p_r(Y41, Y41)) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))) & p_r(X31, Y38) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_s(Y38, Y42) & p_r(Y42, Y42) & p_s(Y38, Y43) & p_r(Y43, Y43) & p_s(Y38, Y44) & p_r(Y44, Y44)) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44))))) => ((Y37 = Y38))))) & ((?[Y45 : obj] : (p_r(Y32, Y45) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_s(Y45, Y46) & p_r(Y46, Y46) & p_s(Y45, Y47) & p_r(Y47, Y47) & p_s(Y45, Y48) & p_r(Y48, Y48)) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48)))))) & (![Y49 : obj, Y50 : obj] : ((p_r(Y32, Y49) & (![Y51 : obj, Y52 : obj, Y53 : obj] : ((p_s(Y49, Y51) & p_r(Y51, Y51) & p_s(Y49, Y52) & p_r(Y52, Y52) & p_s(Y49, Y53) & p_r(Y53, Y53)) => ((Y51 = Y52) | (Y51 = Y53) | (Y52 = Y53)))) & p_r(Y32, Y50) & (![Y54 : obj, Y55 : obj, Y56 : obj] : ((p_s(Y50, Y54) & p_r(Y54, Y54) & p_s(Y50, Y55) & p_r(Y55, Y55) & p_s(Y50, Y56) & p_r(Y56, Y56)) => ((Y54 = Y55) | (Y54 = Y56) | (Y55 = Y56))))) => ((Y49 = Y50))))) & named(Z57) & p_s(X31, Z57) & p_s(Y32, Z57)) => (X31 = Y32)))).
tff(ax_4, axiom, (~((?[V58 : dat] : (dp_d(i_a, V58) & ((V58 = lit_int_0) | (V58 = lit_int_1))))))).
tff(ax_5, axiom, $false).
tff(ax_6, axiom, (i_a != i_b)).
