% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_s(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj] : $false)).
tff(ax_3, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) => (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(X4, Y6) & $true & p_s(X4, Y7) & $true & p_s(X4, Y8) & $true) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z51 : obj, W52 : dat] : ((named(X9) & named(Y10) & ((?[Y11 : obj, Y12 : obj] : (p_s(X9, Y11) & ((?[Y13 : obj] : (p_s(Y13, Y11) & p_r(i_a, Y13))) & (![Y14 : obj, Y15 : obj] : ((p_s(Y14, Y11) & p_r(i_a, Y14) & p_s(Y15, Y11) & p_r(i_a, Y15)) => ((Y14 = Y15))))) & p_s(X9, Y12) & ((?[Y16 : obj] : (p_s(Y16, Y12) & p_r(i_a, Y16))) & (![Y17 : obj, Y18 : obj] : ((p_s(Y17, Y12) & p_r(i_a, Y17) & p_s(Y18, Y12) & p_r(i_a, Y18)) => ((Y17 = Y18))))) & (Y11 != Y12))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(X9, Y19) & ((?[Y22 : obj] : (p_s(Y22, Y19) & p_r(i_a, Y22))) & (![Y23 : obj, Y24 : obj] : ((p_s(Y23, Y19) & p_r(i_a, Y23) & p_s(Y24, Y19) & p_r(i_a, Y24)) => ((Y23 = Y24))))) & p_s(X9, Y20) & ((?[Y25 : obj] : (p_s(Y25, Y20) & p_r(i_a, Y25))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y26, Y20) & p_r(i_a, Y26) & p_s(Y27, Y20) & p_r(i_a, Y27)) => ((Y26 = Y27))))) & p_s(X9, Y21) & ((?[Y28 : obj] : (p_s(Y28, Y21) & p_r(i_a, Y28))) & (![Y29 : obj, Y30 : obj] : ((p_s(Y29, Y21) & p_r(i_a, Y29) & p_s(Y30, Y21) & p_r(i_a, Y30)) => ((Y29 = Y30)))))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) & ((?[Y31 : obj, Y32 : obj] : (p_s(Y10, Y31) & ((?[Y33 : obj] : (p_s(Y33, Y31) & p_r(i_a, Y33))) & (![Y34 : obj, Y35 : obj] : ((p_s(Y34, Y31) & p_r(i_a, Y34) & p_s(Y35, Y31) & p_r(i_a, Y35)) => ((Y34 = Y35))))) & p_s(Y10, Y32) & ((?[Y36 : obj] : (p_s(Y36, Y32) & p_r(i_a, Y36))) & (![Y37 : obj, Y38 : obj] : ((p_s(Y37, Y32) & p_r(i_a, Y37) & p_s(Y38, Y32) & p_r(i_a, Y38)) => ((Y37 = Y38))))) & (Y31 != Y32))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(Y10, Y39) & ((?[Y42 : obj] : (p_s(Y42, Y39) & p_r(i_a, Y42))) & (![Y43 : obj, Y44 : obj] : ((p_s(Y43, Y39) & p_r(i_a, Y43) & p_s(Y44, Y39) & p_r(i_a, Y44)) => ((Y43 = Y44))))) & p_s(Y10, Y40) & ((?[Y45 : obj] : (p_s(Y45, Y40) & p_r(i_a, Y45))) & (![Y46 : obj, Y47 : obj] : ((p_s(Y46, Y40) & p_r(i_a, Y46) & p_s(Y47, Y40) & p_r(i_a, Y47)) => ((Y46 = Y47))))) & p_s(Y10, Y41) & ((?[Y48 : obj] : (p_s(Y48, Y41) & p_r(i_a, Y48))) & (![Y49 : obj, Y50 : obj] : ((p_s(Y49, Y41) & p_r(i_a, Y49) & p_s(Y50, Y41) & p_r(i_a, Y50)) => ((Y49 = Y50)))))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & named(Z51) & p_r(X9, Z51) & p_r(Y10, Z51) & dp_d(X9, W52) & dp_d(Y10, W52)) => (X9 = Y10)))).
tff(ax_5, axiom, $false).
