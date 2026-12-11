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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ($true & (![Y3 : obj] : ~(p_r(Y3, X1) & (![V4 : dat, V5 : dat] : (($false & (dt_integer(V4) & dt_int_ge1(V4)) & $false & (dt_integer(V5) & dt_int_ge1(V5))) => ((V4 = V5)))))))))).
tff(ax_2, axiom, (![X6 : obj, Y7 : obj, Y8 : obj] : ((p_s(X6, Y7) & p_s(X6, Y8)) => (Y7 = Y8)))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj, Z17 : obj, W18 : dat] : ((named(X9) & named(Y10) & (?[Y11 : obj] : (p_r(X9, Y11) & (![Y12 : obj, Y13 : obj] : ((p_r(Y12, Y11) & $true & p_r(Y13, Y11) & $true) => ((Y12 = Y13)))))) & (?[Y14 : obj] : (p_r(Y10, Y14) & (![Y15 : obj, Y16 : obj] : ((p_r(Y15, Y14) & $true & p_r(Y16, Y14) & $true) => ((Y15 = Y16)))))) & named(Z17) & p_s(X9, Z17) & p_s(Y10, Z17) & dp_d(X9, W18) & dp_d(Y10, W18)) => (X9 = Y10)))).
tff(ax_4, axiom, (![X19 : obj, Y20 : obj, Z51 : obj] : ((named(X19) & named(Y20) & ((?[Y21 : obj, Y22 : obj] : (p_s(X19, Y21) & (![Y23 : obj, Y24 : obj] : ((p_s(Y23, Y21) & $false & p_s(Y24, Y21) & $false) => ((Y23 = Y24)))) & p_s(X19, Y22) & (![Y25 : obj, Y26 : obj] : ((p_s(Y25, Y22) & $false & p_s(Y26, Y22) & $false) => ((Y25 = Y26)))) & (Y21 != Y22))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(X19, Y27) & (![Y30 : obj, Y31 : obj] : ((p_s(Y30, Y27) & $false & p_s(Y31, Y27) & $false) => ((Y30 = Y31)))) & p_s(X19, Y28) & (![Y32 : obj, Y33 : obj] : ((p_s(Y32, Y28) & $false & p_s(Y33, Y28) & $false) => ((Y32 = Y33)))) & p_s(X19, Y29) & (![Y34 : obj, Y35 : obj] : ((p_s(Y34, Y29) & $false & p_s(Y35, Y29) & $false) => ((Y34 = Y35))))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & ((?[Y36 : obj, Y37 : obj] : (p_s(Y20, Y36) & (![Y38 : obj, Y39 : obj] : ((p_s(Y38, Y36) & $false & p_s(Y39, Y36) & $false) => ((Y38 = Y39)))) & p_s(Y20, Y37) & (![Y40 : obj, Y41 : obj] : ((p_s(Y40, Y37) & $false & p_s(Y41, Y37) & $false) => ((Y40 = Y41)))) & (Y36 != Y37))) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_s(Y20, Y42) & (![Y45 : obj, Y46 : obj] : ((p_s(Y45, Y42) & $false & p_s(Y46, Y42) & $false) => ((Y45 = Y46)))) & p_s(Y20, Y43) & (![Y47 : obj, Y48 : obj] : ((p_s(Y47, Y43) & $false & p_s(Y48, Y43) & $false) => ((Y47 = Y48)))) & p_s(Y20, Y44) & (![Y49 : obj, Y50 : obj] : ((p_s(Y49, Y44) & $false & p_s(Y50, Y44) & $false) => ((Y49 = Y50))))) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44))))) & named(Z51) & p_r(Z51, X19) & p_r(Z51, Y20)) => (X19 = Y20)))).
tff(ax_5, axiom, p_s(i_b, i_b)).
tff(ax_6, axiom, ~(dp_d(i_b, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
