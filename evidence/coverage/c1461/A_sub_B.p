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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_s(X2, X1) & p_s(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_r(Y5, X4) => ((?[Y6 : obj, Y7 : obj] : (p_r(X4, Y6) & (![V8 : dat] : ~(dp_d(Y6, V8) & dt_def_dt(V8))) & p_r(X4, Y7) & (![V9 : dat] : ~(dp_d(Y7, V9) & dt_def_dt(V9))) & (Y6 != Y7))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(X4, Y10) & (![V13 : dat] : ~(dp_d(Y10, V13) & dt_def_dt(V13))) & p_r(X4, Y11) & (![V14 : dat] : ~(dp_d(Y11, V14) & dt_def_dt(V14))) & p_r(X4, Y12) & (![V15 : dat] : ~(dp_d(Y12, V15) & dt_def_dt(V15)))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))))))).
tff(ax_3, axiom, (![V16 : dat] : (dt_def_dt(V16) <=> (~($true))))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj, Z49 : obj] : ((named(X17) & named(Y18) & ((?[Y19 : obj, Y20 : obj] : (p_r(X17, Y19) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y19) & p_r(Y21, i_a) & p_r(Y22, Y19) & p_r(Y22, i_a)) => ((Y21 = Y22)))) & p_r(X17, Y20) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, Y20) & p_r(Y23, i_a) & p_r(Y24, Y20) & p_r(Y24, i_a)) => ((Y23 = Y24)))) & (Y19 != Y20))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(X17, Y25) & (![Y28 : obj, Y29 : obj] : ((p_r(Y28, Y25) & p_r(Y28, i_a) & p_r(Y29, Y25) & p_r(Y29, i_a)) => ((Y28 = Y29)))) & p_r(X17, Y26) & (![Y30 : obj, Y31 : obj] : ((p_r(Y30, Y26) & p_r(Y30, i_a) & p_r(Y31, Y26) & p_r(Y31, i_a)) => ((Y30 = Y31)))) & p_r(X17, Y27) & (![Y32 : obj, Y33 : obj] : ((p_r(Y32, Y27) & p_r(Y32, i_a) & p_r(Y33, Y27) & p_r(Y33, i_a)) => ((Y32 = Y33))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y18, Y34) & (![Y36 : obj, Y37 : obj] : ((p_r(Y36, Y34) & p_r(Y36, i_a) & p_r(Y37, Y34) & p_r(Y37, i_a)) => ((Y36 = Y37)))) & p_r(Y18, Y35) & (![Y38 : obj, Y39 : obj] : ((p_r(Y38, Y35) & p_r(Y38, i_a) & p_r(Y39, Y35) & p_r(Y39, i_a)) => ((Y38 = Y39)))) & (Y34 != Y35))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y18, Y40) & (![Y43 : obj, Y44 : obj] : ((p_r(Y43, Y40) & p_r(Y43, i_a) & p_r(Y44, Y40) & p_r(Y44, i_a)) => ((Y43 = Y44)))) & p_r(Y18, Y41) & (![Y45 : obj, Y46 : obj] : ((p_r(Y45, Y41) & p_r(Y45, i_a) & p_r(Y46, Y41) & p_r(Y46, i_a)) => ((Y45 = Y46)))) & p_r(Y18, Y42) & (![Y47 : obj, Y48 : obj] : ((p_r(Y47, Y42) & p_r(Y47, i_a) & p_r(Y48, Y42) & p_r(Y48, i_a)) => ((Y47 = Y48))))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & named(Z49) & p_r(Z49, X17) & p_r(Z49, Y18)) => (X17 = Y18)))).
tff(ax_5, axiom, (![X50 : obj, Y51 : obj, Z60 : obj, W61 : dat] : ((named(X50) & named(Y51) & (?[Y52 : obj, Y53 : obj] : (p_s(X50, Y52) & ($true & (![V54 : dat] : ~($false & (dt_integer(V54) & dt_int_le0(V54))))) & p_s(X50, Y53) & ($true & (![V55 : dat] : ~($false & (dt_integer(V55) & dt_int_le0(V55))))) & (Y52 != Y53))) & (?[Y56 : obj, Y57 : obj] : (p_s(Y51, Y56) & ($true & (![V58 : dat] : ~($false & (dt_integer(V58) & dt_int_le0(V58))))) & p_s(Y51, Y57) & ($true & (![V59 : dat] : ~($false & (dt_integer(V59) & dt_int_le0(V59))))) & (Y56 != Y57))) & named(Z60) & p_r(Z60, X50) & p_r(Z60, Y51) & dp_d(X50, W61) & dp_d(Y51, W61)) => (X50 = Y51)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
