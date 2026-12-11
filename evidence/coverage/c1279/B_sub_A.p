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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_r(Y3, X1) & p_r(Y3, X2)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) => (((V5 = lit_int_0)) | (dt_integer(V5) & dt_int_le0(V5)))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z68 : obj] : ((named(X6) & named(Y7) & ((?[Y8 : obj, Y9 : obj] : (p_s(Y8, X6) & ((?[Y10 : obj, Y11 : obj] : (p_r(Y10, Y8) & $false & p_r(Y11, Y8) & $false & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y8) & $false & p_r(Y13, Y8) & $false & p_r(Y14, Y8) & $false) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & p_s(Y9, X6) & ((?[Y15 : obj, Y16 : obj] : (p_r(Y15, Y9) & $false & p_r(Y16, Y9) & $false & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y9) & $false & p_r(Y18, Y9) & $false & p_r(Y19, Y9) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & (Y8 != Y9))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, X6) & ((?[Y23 : obj, Y24 : obj] : (p_r(Y23, Y20) & $false & p_r(Y24, Y20) & $false & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y20) & $false & p_r(Y26, Y20) & $false & p_r(Y27, Y20) & $false) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & p_s(Y21, X6) & ((?[Y28 : obj, Y29 : obj] : (p_r(Y28, Y21) & $false & p_r(Y29, Y21) & $false & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, Y21) & $false & p_r(Y31, Y21) & $false & p_r(Y32, Y21) & $false) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & p_s(Y22, X6) & ((?[Y33 : obj, Y34 : obj] : (p_r(Y33, Y22) & $false & p_r(Y34, Y22) & $false & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y35, Y22) & $false & p_r(Y36, Y22) & $false & p_r(Y37, Y22) & $false) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37)))))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & ((?[Y38 : obj, Y39 : obj] : (p_s(Y38, Y7) & ((?[Y40 : obj, Y41 : obj] : (p_r(Y40, Y38) & $false & p_r(Y41, Y38) & $false & (Y40 != Y41))) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_r(Y42, Y38) & $false & p_r(Y43, Y38) & $false & p_r(Y44, Y38) & $false) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44))))) & p_s(Y39, Y7) & ((?[Y45 : obj, Y46 : obj] : (p_r(Y45, Y39) & $false & p_r(Y46, Y39) & $false & (Y45 != Y46))) & (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_r(Y47, Y39) & $false & p_r(Y48, Y39) & $false & p_r(Y49, Y39) & $false) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49))))) & (Y38 != Y39))) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_s(Y50, Y7) & ((?[Y53 : obj, Y54 : obj] : (p_r(Y53, Y50) & $false & p_r(Y54, Y50) & $false & (Y53 != Y54))) & (![Y55 : obj, Y56 : obj, Y57 : obj] : ((p_r(Y55, Y50) & $false & p_r(Y56, Y50) & $false & p_r(Y57, Y50) & $false) => ((Y55 = Y56) | (Y55 = Y57) | (Y56 = Y57))))) & p_s(Y51, Y7) & ((?[Y58 : obj, Y59 : obj] : (p_r(Y58, Y51) & $false & p_r(Y59, Y51) & $false & (Y58 != Y59))) & (![Y60 : obj, Y61 : obj, Y62 : obj] : ((p_r(Y60, Y51) & $false & p_r(Y61, Y51) & $false & p_r(Y62, Y51) & $false) => ((Y60 = Y61) | (Y60 = Y62) | (Y61 = Y62))))) & p_s(Y52, Y7) & ((?[Y63 : obj, Y64 : obj] : (p_r(Y63, Y52) & $false & p_r(Y64, Y52) & $false & (Y63 != Y64))) & (![Y65 : obj, Y66 : obj, Y67 : obj] : ((p_r(Y65, Y52) & $false & p_r(Y66, Y52) & $false & p_r(Y67, Y52) & $false) => ((Y65 = Y66) | (Y65 = Y67) | (Y66 = Y67)))))) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52))))) & named(Z68) & p_r(X6, Z68) & p_r(Y7, Z68)) => (X6 = Y7)))).
tff(ax_4, axiom, $true).
tff(ax_5, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
