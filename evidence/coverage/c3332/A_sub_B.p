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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_s(X1, X2) & p_s(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) <=> p_s(Y5, X4)))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : (dp_d(X6, V7) <=> $false))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z14 : obj, W15 : dat] : ((named(X8) & named(Y9) & (?[Y10 : obj] : (p_r(Y10, X8) & (![Y11 : obj] : ~(p_r(Y10, Y11) & c_A(Y11))))) & (?[Y12 : obj] : (p_r(Y12, Y9) & (![Y13 : obj] : ~(p_r(Y12, Y13) & c_A(Y13))))) & named(Z14) & $true & $true & dp_d(X8, W15) & dp_d(Y9, W15)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z58 : obj] : ((named(X16) & named(Y17) & ((?[Y18 : obj, Y19 : obj] : (p_r(X16, Y18) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y18, Y20) & c_B(Y20) & p_s(Y18, Y21) & c_B(Y21) & p_s(Y18, Y22) & c_B(Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & p_r(X16, Y19) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y19, Y23) & c_B(Y23) & p_s(Y19, Y24) & c_B(Y24) & p_s(Y19, Y25) & c_B(Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & (Y18 != Y19))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(X16, Y26) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y26, Y29) & c_B(Y29) & p_s(Y26, Y30) & c_B(Y30) & p_s(Y26, Y31) & c_B(Y31)) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_r(X16, Y27) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y27, Y32) & c_B(Y32) & p_s(Y27, Y33) & c_B(Y33) & p_s(Y27, Y34) & c_B(Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))) & p_r(X16, Y28) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y28, Y35) & c_B(Y35) & p_s(Y28, Y36) & c_B(Y36) & p_s(Y28, Y37) & c_B(Y37)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & ((?[Y38 : obj, Y39 : obj] : (p_r(Y17, Y38) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(Y38, Y40) & c_B(Y40) & p_s(Y38, Y41) & c_B(Y41) & p_s(Y38, Y42) & c_B(Y42)) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42)))) & p_r(Y17, Y39) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_s(Y39, Y43) & c_B(Y43) & p_s(Y39, Y44) & c_B(Y44) & p_s(Y39, Y45) & c_B(Y45)) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))) & (Y38 != Y39))) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_r(Y17, Y46) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_s(Y46, Y49) & c_B(Y49) & p_s(Y46, Y50) & c_B(Y50) & p_s(Y46, Y51) & c_B(Y51)) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51)))) & p_r(Y17, Y47) & (![Y52 : obj, Y53 : obj, Y54 : obj] : ((p_s(Y47, Y52) & c_B(Y52) & p_s(Y47, Y53) & c_B(Y53) & p_s(Y47, Y54) & c_B(Y54)) => ((Y52 = Y53) | (Y52 = Y54) | (Y53 = Y54)))) & p_r(Y17, Y48) & (![Y55 : obj, Y56 : obj, Y57 : obj] : ((p_s(Y48, Y55) & c_B(Y55) & p_s(Y48, Y56) & c_B(Y56) & p_s(Y48, Y57) & c_B(Y57)) => ((Y55 = Y56) | (Y55 = Y57) | (Y56 = Y57))))) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48))))) & named(Z58) & p_s(Z58, X16) & p_s(Z58, Y17)) => (X16 = Y17)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
