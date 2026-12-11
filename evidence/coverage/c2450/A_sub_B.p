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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_s(Y3, X1) & p_s(Y3, X2)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($true => $true))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z8 : obj] : (($false & $false) => $false))).
tff(ax_4, axiom, (![X9 : obj, V10 : dat] : (dp_d(X9, V10) => (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(X9, Y11) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y11, Y14) & $true & p_s(Y11, Y15) & $true & p_s(Y11, Y16) & $true) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & p_s(X9, Y12) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y12, Y17) & $true & p_s(Y12, Y18) & $true & p_s(Y12, Y19) & $true) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & p_s(X9, Y13) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y13, Y20) & $true & p_s(Y13, Y21) & $true & p_s(Y13, Y22) & $true) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, Z55 : obj, W56 : dat] : ((named(X23) & named(Y24) & ((?[Y25 : obj, Y26 : obj] : (p_s(X23, Y25) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y25) & p_r(Y27, i_b) & p_r(Y28, Y25) & p_r(Y28, i_b)) => ((Y27 = Y28)))) & p_s(X23, Y26) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y26) & p_r(Y29, i_b) & p_r(Y30, Y26) & p_r(Y30, i_b)) => ((Y29 = Y30)))) & (Y25 != Y26))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(X23, Y31) & (![Y34 : obj, Y35 : obj] : ((p_r(Y34, Y31) & p_r(Y34, i_b) & p_r(Y35, Y31) & p_r(Y35, i_b)) => ((Y34 = Y35)))) & p_s(X23, Y32) & (![Y36 : obj, Y37 : obj] : ((p_r(Y36, Y32) & p_r(Y36, i_b) & p_r(Y37, Y32) & p_r(Y37, i_b)) => ((Y36 = Y37)))) & p_s(X23, Y33) & (![Y38 : obj, Y39 : obj] : ((p_r(Y38, Y33) & p_r(Y38, i_b) & p_r(Y39, Y33) & p_r(Y39, i_b)) => ((Y38 = Y39))))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & ((?[Y40 : obj, Y41 : obj] : (p_s(Y24, Y40) & (![Y42 : obj, Y43 : obj] : ((p_r(Y42, Y40) & p_r(Y42, i_b) & p_r(Y43, Y40) & p_r(Y43, i_b)) => ((Y42 = Y43)))) & p_s(Y24, Y41) & (![Y44 : obj, Y45 : obj] : ((p_r(Y44, Y41) & p_r(Y44, i_b) & p_r(Y45, Y41) & p_r(Y45, i_b)) => ((Y44 = Y45)))) & (Y40 != Y41))) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_s(Y24, Y46) & (![Y49 : obj, Y50 : obj] : ((p_r(Y49, Y46) & p_r(Y49, i_b) & p_r(Y50, Y46) & p_r(Y50, i_b)) => ((Y49 = Y50)))) & p_s(Y24, Y47) & (![Y51 : obj, Y52 : obj] : ((p_r(Y51, Y47) & p_r(Y51, i_b) & p_r(Y52, Y47) & p_r(Y52, i_b)) => ((Y51 = Y52)))) & p_s(Y24, Y48) & (![Y53 : obj, Y54 : obj] : ((p_r(Y53, Y48) & p_r(Y53, i_b) & p_r(Y54, Y48) & p_r(Y54, i_b)) => ((Y53 = Y54))))) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48))))) & named(Z55) & $true & $true & dp_d(X23, W56) & dp_d(Y24, W56)) => (X23 = Y24)))).
tff(ax_6, axiom, (![X57 : obj, Y58 : obj, Z65 : obj, W66 : dat] : ((named(X57) & named(Y58) & (![Y59 : obj] : ~(p_r(X57, Y59) & (?[Y60 : obj, Y61 : obj] : (p_s(Y59, Y60) & p_s(Y60, Y60) & p_s(Y59, Y61) & p_s(Y61, Y61) & (Y60 != Y61))))) & (![Y62 : obj] : ~(p_r(Y58, Y62) & (?[Y63 : obj, Y64 : obj] : (p_s(Y62, Y63) & p_s(Y63, Y63) & p_s(Y62, Y64) & p_s(Y64, Y64) & (Y63 != Y64))))) & named(Z65) & p_s(X57, Z65) & p_s(Y58, Z65) & dp_d(X57, W66) & dp_d(Y58, W66)) => (X57 = Y58)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
