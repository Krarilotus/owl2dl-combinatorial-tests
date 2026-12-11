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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) <=> p_s(X3, Y4)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($false => (?[Y7 : obj, Y8 : obj] : (p_s(Y7, X5) & ((?[Y9 : obj] : (p_s(Y7, Y9) & $false)) & (![Y10 : obj, Y11 : obj] : ((p_s(Y7, Y10) & $false & p_s(Y7, Y11) & $false) => ((Y10 = Y11))))) & p_s(Y8, X5) & ((?[Y12 : obj] : (p_s(Y8, Y12) & $false)) & (![Y13 : obj, Y14 : obj] : ((p_s(Y8, Y13) & $false & p_s(Y8, Y14) & $false) => ((Y13 = Y14))))) & (Y7 != Y8)))))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj, Z41 : obj] : ((named(X15) & named(Y16) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(X15, Y17) & ((?[Y20 : obj] : (p_r(Y17, Y20) & $true)) & (![Y21 : obj, Y22 : obj] : ((p_r(Y17, Y21) & $true & p_r(Y17, Y22) & $true) => ((Y21 = Y22))))) & p_s(X15, Y18) & ((?[Y23 : obj] : (p_r(Y18, Y23) & $true)) & (![Y24 : obj, Y25 : obj] : ((p_r(Y18, Y24) & $true & p_r(Y18, Y25) & $true) => ((Y24 = Y25))))) & p_s(X15, Y19) & ((?[Y26 : obj] : (p_r(Y19, Y26) & $true)) & (![Y27 : obj, Y28 : obj] : ((p_r(Y19, Y27) & $true & p_r(Y19, Y28) & $true) => ((Y27 = Y28)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y16, Y29) & ((?[Y32 : obj] : (p_r(Y29, Y32) & $true)) & (![Y33 : obj, Y34 : obj] : ((p_r(Y29, Y33) & $true & p_r(Y29, Y34) & $true) => ((Y33 = Y34))))) & p_s(Y16, Y30) & ((?[Y35 : obj] : (p_r(Y30, Y35) & $true)) & (![Y36 : obj, Y37 : obj] : ((p_r(Y30, Y36) & $true & p_r(Y30, Y37) & $true) => ((Y36 = Y37))))) & p_s(Y16, Y31) & ((?[Y38 : obj] : (p_r(Y31, Y38) & $true)) & (![Y39 : obj, Y40 : obj] : ((p_r(Y31, Y39) & $true & p_r(Y31, Y40) & $true) => ((Y39 = Y40)))))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & named(Z41) & p_r(X15, Z41) & p_r(Y16, Z41)) => (X15 = Y16)))).
tff(ax_5, axiom, (![X42 : obj, Y43 : obj, Z56 : obj, W57 : dat] : ((named(X42) & named(Y43) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(X42, Y44) & (?[V47 : dat] : ($false & (dt_integer(V47) & dt_int_ge1(V47)))) & p_r(X42, Y45) & (?[V48 : dat] : ($false & (dt_integer(V48) & dt_int_ge1(V48)))) & p_r(X42, Y46) & (?[V49 : dat] : ($false & (dt_integer(V49) & dt_int_ge1(V49))))) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46)))) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_r(Y43, Y50) & (?[V53 : dat] : ($false & (dt_integer(V53) & dt_int_ge1(V53)))) & p_r(Y43, Y51) & (?[V54 : dat] : ($false & (dt_integer(V54) & dt_int_ge1(V54)))) & p_r(Y43, Y52) & (?[V55 : dat] : ($false & (dt_integer(V55) & dt_int_ge1(V55))))) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52)))) & named(Z56) & p_s(X42, Z56) & p_s(Y43, Z56) & dp_d(X42, W57) & dp_d(Y43, W57)) => (X42 = Y43)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
