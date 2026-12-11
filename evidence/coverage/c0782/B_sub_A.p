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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) <=> p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => (?[Y5 : obj] : (p_s(X3, Y5) & (?[V6 : dat] : (dp_d(Y5, V6) & dt_string(V6)))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_r(Y8, X7) => (?[Y9 : obj, Y10 : obj] : (p_r(Y8, Y9) & (![Y11 : obj] : (p_s(Y9, Y11) => p_s(Y11, i_b))) & p_r(Y8, Y10) & (![Y12 : obj] : (p_s(Y10, Y12) => p_s(Y12, i_b))) & (Y9 != Y10)))))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj, Z55 : obj] : ((named(X13) & named(Y14) & ((?[Y15 : obj, Y16 : obj] : (p_r(Y15, X13) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y15, Y17) & $false & p_s(Y15, Y18) & $false & p_s(Y15, Y19) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & p_r(Y16, X13) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y16, Y20) & $false & p_s(Y16, Y21) & $false & p_s(Y16, Y22) & $false) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & (Y15 != Y16))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, X13) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y23, Y26) & $false & p_s(Y23, Y27) & $false & p_s(Y23, Y28) & $false) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & p_r(Y24, X13) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y24, Y29) & $false & p_s(Y24, Y30) & $false & p_s(Y24, Y31) & $false) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_r(Y25, X13) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y25, Y32) & $false & p_s(Y25, Y33) & $false & p_s(Y25, Y34) & $false) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & ((?[Y35 : obj, Y36 : obj] : (p_r(Y35, Y14) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_s(Y35, Y37) & $false & p_s(Y35, Y38) & $false & p_s(Y35, Y39) & $false) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39)))) & p_r(Y36, Y14) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(Y36, Y40) & $false & p_s(Y36, Y41) & $false & p_s(Y36, Y42) & $false) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42)))) & (Y35 != Y36))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y43, Y14) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_s(Y43, Y46) & $false & p_s(Y43, Y47) & $false & p_s(Y43, Y48) & $false) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48)))) & p_r(Y44, Y14) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_s(Y44, Y49) & $false & p_s(Y44, Y50) & $false & p_s(Y44, Y51) & $false) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51)))) & p_r(Y45, Y14) & (![Y52 : obj, Y53 : obj, Y54 : obj] : ((p_s(Y45, Y52) & $false & p_s(Y45, Y53) & $false & p_s(Y45, Y54) & $false) => ((Y52 = Y53) | (Y52 = Y54) | (Y53 = Y54))))) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45))))) & named(Z55) & p_s(X13, Z55) & p_s(Y14, Z55)) => (X13 = Y14)))).
tff(ax_5, axiom, (![X56 : obj, Y57 : obj, Z58 : obj] : ((named(X56) & named(Y57) & (((X56 = i_a)) | ((X56 = i_b))) & (((Y57 = i_a)) | ((Y57 = i_b))) & named(Z58) & $true & $true) => (X56 = Y57)))).
tff(ax_6, axiom, dp_d(i_b, lit_int_1)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
