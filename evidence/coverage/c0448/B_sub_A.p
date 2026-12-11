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
tff(ax_1, axiom, (![X1 : obj] : ((?[V2 : dat] : ($false & (dt_integer(V2) & dt_int_le0(V2)))) <=> $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => $true))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z31 : obj] : ((named(X5) & named(Y6) & ((?[Y7 : obj] : (p_r(X5, Y7) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(Y8, Y7) & $false & p_s(Y9, Y7) & $false & p_s(Y10, Y7) & $false) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))))) & (![Y11 : obj, Y12 : obj] : ((p_r(X5, Y11) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, Y11) & $false & p_s(Y14, Y11) & $false & p_s(Y15, Y11) & $false) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))) & p_r(X5, Y12) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, Y12) & $false & p_s(Y17, Y12) & $false & p_s(Y18, Y12) & $false) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) => ((Y11 = Y12))))) & ((?[Y19 : obj] : (p_r(Y6, Y19) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, Y19) & $false & p_s(Y21, Y19) & $false & p_s(Y22, Y19) & $false) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))) & (![Y23 : obj, Y24 : obj] : ((p_r(Y6, Y23) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y25, Y23) & $false & p_s(Y26, Y23) & $false & p_s(Y27, Y23) & $false) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & p_r(Y6, Y24) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y24) & $false & p_s(Y29, Y24) & $false & p_s(Y30, Y24) & $false) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) => ((Y23 = Y24))))) & named(Z31) & p_r(Z31, X5) & p_r(Z31, Y6)) => (X5 = Y6)))).
tff(ax_4, axiom, (![X32 : obj, Y33 : obj, Z38 : obj, W39 : dat] : ((named(X32) & named(Y33) & ($true & (![Y34 : obj] : ~(p_r(X32, Y34) & (![Y35 : obj] : ~(p_r(Y35, Y34) & ((Y35 = i_b))))))) & ($true & (![Y36 : obj] : ~(p_r(Y33, Y36) & (![Y37 : obj] : ~(p_r(Y37, Y36) & ((Y37 = i_b))))))) & named(Z38) & p_s(X32, Z38) & p_s(Y33, Z38) & dp_d(X32, W39) & dp_d(Y33, W39)) => (X32 = Y33)))).
tff(ax_5, axiom, (![X40 : obj, Y41 : obj, Z48 : obj] : ((named(X40) & named(Y41) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_r(X40, Y42) & $true & p_r(X40, Y43) & $true & p_r(X40, Y44) & $true) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44)))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_r(Y41, Y45) & $true & p_r(Y41, Y46) & $true & p_r(Y41, Y47) & $true) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47)))) & named(Z48) & $true & $true) => (X40 = Y41)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
