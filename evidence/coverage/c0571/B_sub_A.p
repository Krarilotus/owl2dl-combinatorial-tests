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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : (($true & p_r(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) => ((?[Y6 : obj] : (p_s(Y6, Y5) & (?[Y7 : obj] : (p_s(Y7, Y6) & $false)))) & (![Y8 : obj, Y9 : obj] : ((p_s(Y8, Y5) & (?[Y10 : obj] : (p_s(Y10, Y8) & $false)) & p_s(Y9, Y5) & (?[Y11 : obj] : (p_s(Y11, Y9) & $false))) => ((Y8 = Y9)))))))).
tff(ax_3, axiom, (![X12 : obj, Y13 : obj] : (p_s(Y13, X12) => ((?[Y14 : obj] : (p_s(Y14, Y13) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, Y14) & $false & p_s(Y16, Y14) & $false) => ((Y15 = Y16)))))) & (![Y17 : obj, Y18 : obj] : ((p_s(Y17, Y13) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y17) & $false & p_s(Y20, Y17) & $false) => ((Y19 = Y20)))) & p_s(Y18, Y13) & (![Y21 : obj, Y22 : obj] : ((p_s(Y21, Y18) & $false & p_s(Y22, Y18) & $false) => ((Y21 = Y22))))) => ((Y17 = Y18)))))))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj, Z49 : obj, W50 : dat] : ((named(X23) & named(Y24) & ((?[Y25 : obj] : (p_s(X23, Y25) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y25) & $true & p_r(Y27, Y25) & $true & p_r(Y28, Y25) & $true) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))))) & (![Y29 : obj, Y30 : obj] : ((p_s(X23, Y29) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y31, Y29) & $true & p_r(Y32, Y29) & $true & p_r(Y33, Y29) & $true) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))) & p_s(X23, Y30) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y34, Y30) & $true & p_r(Y35, Y30) & $true & p_r(Y36, Y30) & $true) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) => ((Y29 = Y30))))) & ((?[Y37 : obj] : (p_s(Y24, Y37) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y38, Y37) & $true & p_r(Y39, Y37) & $true & p_r(Y40, Y37) & $true) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40)))))) & (![Y41 : obj, Y42 : obj] : ((p_s(Y24, Y41) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y43, Y41) & $true & p_r(Y44, Y41) & $true & p_r(Y45, Y41) & $true) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))) & p_s(Y24, Y42) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_r(Y46, Y42) & $true & p_r(Y47, Y42) & $true & p_r(Y48, Y42) & $true) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48))))) => ((Y41 = Y42))))) & named(Z49) & p_r(X23, Z49) & p_r(Y24, Z49) & dp_d(X23, W50) & dp_d(Y24, W50)) => (X23 = Y24)))).
tff(ax_5, axiom, $true).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
