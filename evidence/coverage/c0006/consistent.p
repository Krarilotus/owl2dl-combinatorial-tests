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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => ($true & (![Y3 : obj] : ~(p_s(X1, Y3) & (![V4 : dat] : ($false => $true)))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => ((?[Y7 : obj] : (p_r(X5, Y7) & (![Y8 : obj, Y9 : obj] : ((p_s(Y8, Y7) & p_r(Y8, i_a) & p_s(Y9, Y7) & p_r(Y9, i_a)) => ((Y8 = Y9)))))) & (![Y10 : obj, Y11 : obj] : ((p_r(X5, Y10) & (![Y12 : obj, Y13 : obj] : ((p_s(Y12, Y10) & p_r(Y12, i_a) & p_s(Y13, Y10) & p_r(Y13, i_a)) => ((Y12 = Y13)))) & p_r(X5, Y11) & (![Y14 : obj, Y15 : obj] : ((p_s(Y14, Y11) & p_r(Y14, i_a) & p_s(Y15, Y11) & p_r(Y15, i_a)) => ((Y14 = Y15))))) => ((Y10 = Y11)))))))).
tff(ax_3, axiom, (![X16 : obj, Y17 : obj] : ($false => ((?[Y18 : obj, Y19 : obj] : (p_r(Y18, Y17) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, Y18) & ((Y20 = i_a)) & p_s(Y21, Y18) & ((Y21 = i_a))) => ((Y20 = Y21)))) & p_r(Y19, Y17) & (![Y22 : obj, Y23 : obj] : ((p_s(Y22, Y19) & ((Y22 = i_a)) & p_s(Y23, Y19) & ((Y23 = i_a))) => ((Y22 = Y23)))) & (Y18 != Y19))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y17) & (![Y27 : obj, Y28 : obj] : ((p_s(Y27, Y24) & ((Y27 = i_a)) & p_s(Y28, Y24) & ((Y28 = i_a))) => ((Y27 = Y28)))) & p_r(Y25, Y17) & (![Y29 : obj, Y30 : obj] : ((p_s(Y29, Y25) & ((Y29 = i_a)) & p_s(Y30, Y25) & ((Y30 = i_a))) => ((Y29 = Y30)))) & p_r(Y26, Y17) & (![Y31 : obj, Y32 : obj] : ((p_s(Y31, Y26) & ((Y31 = i_a)) & p_s(Y32, Y26) & ((Y32 = i_a))) => ((Y31 = Y32))))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))))))).
tff(ax_4, axiom, (![X33 : obj, Y34 : obj, Z59 : obj] : ((named(X33) & named(Y34) & (![Y35 : obj, Y36 : obj] : ((p_r(Y35, X33) & ((?[Y37 : obj, Y38 : obj] : (p_r(Y35, Y37) & p_s(Y37, Y37) & p_r(Y35, Y38) & p_s(Y38, Y38) & (Y37 != Y38))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y35, Y39) & p_s(Y39, Y39) & p_r(Y35, Y40) & p_s(Y40, Y40) & p_r(Y35, Y41) & p_s(Y41, Y41)) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & p_r(Y36, X33) & ((?[Y42 : obj, Y43 : obj] : (p_r(Y36, Y42) & p_s(Y42, Y42) & p_r(Y36, Y43) & p_s(Y43, Y43) & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y36, Y44) & p_s(Y44, Y44) & p_r(Y36, Y45) & p_s(Y45, Y45) & p_r(Y36, Y46) & p_s(Y46, Y46)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46)))))) => ((Y35 = Y36)))) & (![Y47 : obj, Y48 : obj] : ((p_r(Y47, Y34) & ((?[Y49 : obj, Y50 : obj] : (p_r(Y47, Y49) & p_s(Y49, Y49) & p_r(Y47, Y50) & p_s(Y50, Y50) & (Y49 != Y50))) & (![Y51 : obj, Y52 : obj, Y53 : obj] : ((p_r(Y47, Y51) & p_s(Y51, Y51) & p_r(Y47, Y52) & p_s(Y52, Y52) & p_r(Y47, Y53) & p_s(Y53, Y53)) => ((Y51 = Y52) | (Y51 = Y53) | (Y52 = Y53))))) & p_r(Y48, Y34) & ((?[Y54 : obj, Y55 : obj] : (p_r(Y48, Y54) & p_s(Y54, Y54) & p_r(Y48, Y55) & p_s(Y55, Y55) & (Y54 != Y55))) & (![Y56 : obj, Y57 : obj, Y58 : obj] : ((p_r(Y48, Y56) & p_s(Y56, Y56) & p_r(Y48, Y57) & p_s(Y57, Y57) & p_r(Y48, Y58) & p_s(Y58, Y58)) => ((Y56 = Y57) | (Y56 = Y58) | (Y57 = Y58)))))) => ((Y47 = Y48)))) & named(Z59) & $true & $true) => (X33 = Y34)))).
tff(ax_5, axiom, ((?[Y60 : obj] : (p_s(i_b, Y60) & (![Y61 : obj, Y62 : obj] : ((p_s(Y61, Y60) & p_s(i_a, Y61) & p_s(Y62, Y60) & p_s(i_a, Y62)) => ((Y61 = Y62)))))) & (![Y63 : obj, Y64 : obj] : ((p_s(i_b, Y63) & (![Y65 : obj, Y66 : obj] : ((p_s(Y65, Y63) & p_s(i_a, Y65) & p_s(Y66, Y63) & p_s(i_a, Y66)) => ((Y65 = Y66)))) & p_s(i_b, Y64) & (![Y67 : obj, Y68 : obj] : ((p_s(Y67, Y64) & p_s(i_a, Y67) & p_s(Y68, Y64) & p_s(i_a, Y68)) => ((Y67 = Y68))))) => ((Y63 = Y64)))))).
tff(ax_6, axiom, (c_B(i_a) & $true)).
