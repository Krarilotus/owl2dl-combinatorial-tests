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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_s(X1, X2) & p_r(X3, X2)) => p_r(X3, X1)))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => (![V6 : dat, V7 : dat] : ((dp_d(X4, V6) & (~($true)) & dp_d(X4, V7) & (~($true))) => ((V6 = V7))))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj] : ($true => (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y9, Y10) & ($true & (![Y13 : obj] : ~(p_s(Y10, Y13) & p_r(Y13, i_a)))) & p_s(Y9, Y11) & ($true & (![Y14 : obj] : ~(p_s(Y11, Y14) & p_r(Y14, i_a)))) & p_s(Y9, Y12) & ($true & (![Y15 : obj] : ~(p_s(Y12, Y15) & p_r(Y15, i_a))))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))))).
tff(ax_4, axiom, (![X16 : obj, Y17 : obj, Z18 : obj] : ((p_r(Y17, X16) & p_r(Z18, Y17)) => p_r(Z18, X16)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z57 : obj, W58 : dat] : ((named(X19) & named(Y20) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(X19, Y21) & ((?[Y24 : obj, Y25 : obj] : (p_s(Y21, Y24) & $false & p_s(Y21, Y25) & $false & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y21, Y26) & $false & p_s(Y21, Y27) & $false & p_s(Y21, Y28) & $false) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & p_s(X19, Y22) & ((?[Y29 : obj, Y30 : obj] : (p_s(Y22, Y29) & $false & p_s(Y22, Y30) & $false & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y22, Y31) & $false & p_s(Y22, Y32) & $false & p_s(Y22, Y33) & $false) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_s(X19, Y23) & ((?[Y34 : obj, Y35 : obj] : (p_s(Y23, Y34) & $false & p_s(Y23, Y35) & $false & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y23, Y36) & $false & p_s(Y23, Y37) & $false & p_s(Y23, Y38) & $false) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(Y20, Y39) & ((?[Y42 : obj, Y43 : obj] : (p_s(Y39, Y42) & $false & p_s(Y39, Y43) & $false & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_s(Y39, Y44) & $false & p_s(Y39, Y45) & $false & p_s(Y39, Y46) & $false) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) & p_s(Y20, Y40) & ((?[Y47 : obj, Y48 : obj] : (p_s(Y40, Y47) & $false & p_s(Y40, Y48) & $false & (Y47 != Y48))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_s(Y40, Y49) & $false & p_s(Y40, Y50) & $false & p_s(Y40, Y51) & $false) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51))))) & p_s(Y20, Y41) & ((?[Y52 : obj, Y53 : obj] : (p_s(Y41, Y52) & $false & p_s(Y41, Y53) & $false & (Y52 != Y53))) & (![Y54 : obj, Y55 : obj, Y56 : obj] : ((p_s(Y41, Y54) & $false & p_s(Y41, Y55) & $false & p_s(Y41, Y56) & $false) => ((Y54 = Y55) | (Y54 = Y56) | (Y55 = Y56)))))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))) & named(Z57) & $true & $true & dp_d(X19, W58) & dp_d(Y20, W58)) => (X19 = Y20)))).
tff(ax_6, axiom, (![X59 : obj, Y60 : obj, Z65 : obj] : ((named(X59) & named(Y60) & ($true & (![Y61 : obj] : ~(p_s(Y61, X59) & (![Y62 : obj] : ($true => p_s(Y62, Y62)))))) & ($true & (![Y63 : obj] : ~(p_s(Y63, Y60) & (![Y64 : obj] : ($true => p_s(Y64, Y64)))))) & named(Z65) & p_s(Z65, X59) & p_s(Z65, Y60)) => (X59 = Y60)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
