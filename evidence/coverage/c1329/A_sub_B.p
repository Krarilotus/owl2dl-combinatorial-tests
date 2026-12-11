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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => p_r(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => (?[Y5 : obj] : (p_r(X3, Y5) & (?[V6 : dat] : (dp_d(Y5, V6) & dt_integer(V6)))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($true => ((?[Y9 : obj, Y10 : obj] : (p_r(Y9, X7) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y9, Y11) & $true & p_s(Y9, Y12) & $true & p_s(Y9, Y13) & $true) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))) & p_r(Y10, X7) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y10, Y14) & $true & p_s(Y10, Y15) & $true & p_s(Y10, Y16) & $true) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & (Y9 != Y10))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, X7) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y17, Y20) & $true & p_s(Y17, Y21) & $true & p_s(Y17, Y22) & $true) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & p_r(Y18, X7) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y18, Y23) & $true & p_s(Y18, Y24) & $true & p_s(Y18, Y25) & $true) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & p_r(Y19, X7) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y19, Y26) & $true & p_s(Y19, Y27) & $true & p_s(Y19, Y28) & $true) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
tff(ax_4, axiom, (![X29 : obj, X30 : obj, Y31 : obj] : ((p_s(X29, Y31) & p_s(X30, Y31)) => (X29 = X30)))).
tff(ax_5, axiom, (![X32 : obj, Y33 : obj, W58 : dat] : ((named(X32) & named(Y33) & ((?[Y34 : obj] : (p_r(Y34, X32) & ((?[Y35 : obj] : (p_s(Y34, Y35) & ((Y35 = i_a)))) & (![Y36 : obj, Y37 : obj] : ((p_s(Y34, Y36) & ((Y36 = i_a)) & p_s(Y34, Y37) & ((Y37 = i_a))) => ((Y36 = Y37))))))) & (![Y38 : obj, Y39 : obj] : ((p_r(Y38, X32) & ((?[Y40 : obj] : (p_s(Y38, Y40) & ((Y40 = i_a)))) & (![Y41 : obj, Y42 : obj] : ((p_s(Y38, Y41) & ((Y41 = i_a)) & p_s(Y38, Y42) & ((Y42 = i_a))) => ((Y41 = Y42))))) & p_r(Y39, X32) & ((?[Y43 : obj] : (p_s(Y39, Y43) & ((Y43 = i_a)))) & (![Y44 : obj, Y45 : obj] : ((p_s(Y39, Y44) & ((Y44 = i_a)) & p_s(Y39, Y45) & ((Y45 = i_a))) => ((Y44 = Y45)))))) => ((Y38 = Y39))))) & ((?[Y46 : obj] : (p_r(Y46, Y33) & ((?[Y47 : obj] : (p_s(Y46, Y47) & ((Y47 = i_a)))) & (![Y48 : obj, Y49 : obj] : ((p_s(Y46, Y48) & ((Y48 = i_a)) & p_s(Y46, Y49) & ((Y49 = i_a))) => ((Y48 = Y49))))))) & (![Y50 : obj, Y51 : obj] : ((p_r(Y50, Y33) & ((?[Y52 : obj] : (p_s(Y50, Y52) & ((Y52 = i_a)))) & (![Y53 : obj, Y54 : obj] : ((p_s(Y50, Y53) & ((Y53 = i_a)) & p_s(Y50, Y54) & ((Y54 = i_a))) => ((Y53 = Y54))))) & p_r(Y51, Y33) & ((?[Y55 : obj] : (p_s(Y51, Y55) & ((Y55 = i_a)))) & (![Y56 : obj, Y57 : obj] : ((p_s(Y51, Y56) & ((Y56 = i_a)) & p_s(Y51, Y57) & ((Y57 = i_a))) => ((Y56 = Y57)))))) => ((Y50 = Y51))))) & dp_d(X32, W58) & dp_d(Y33, W58)) => (X32 = Y33)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
