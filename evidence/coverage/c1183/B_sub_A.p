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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (?[Y3 : obj] : (p_s(Y3, Y2) & (![Y4 : obj] : ~(p_r(Y3, Y4) & $true))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj, Y7 : obj] : ((p_s(Y6, X5) & p_s(Y7, X5)) => (Y6 = Y7)))).
tff(ax_3, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => (![V10 : dat] : (dp_d(X8, V10) => ((V10 = lit_int_0))))))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z33 : obj] : ((named(X11) & named(Y12) & ((?[Y13 : obj, Y14 : obj] : (p_r(X11, Y13) & (![Y15 : obj] : ~(p_r(Y15, Y13) & p_r(i_b, Y15))) & p_r(X11, Y14) & (![Y16 : obj] : ~(p_r(Y16, Y14) & p_r(i_b, Y16))) & (Y13 != Y14))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(X11, Y17) & (![Y20 : obj] : ~(p_r(Y20, Y17) & p_r(i_b, Y20))) & p_r(X11, Y18) & (![Y21 : obj] : ~(p_r(Y21, Y18) & p_r(i_b, Y21))) & p_r(X11, Y19) & (![Y22 : obj] : ~(p_r(Y22, Y19) & p_r(i_b, Y22)))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & ((?[Y23 : obj, Y24 : obj] : (p_r(Y12, Y23) & (![Y25 : obj] : ~(p_r(Y25, Y23) & p_r(i_b, Y25))) & p_r(Y12, Y24) & (![Y26 : obj] : ~(p_r(Y26, Y24) & p_r(i_b, Y26))) & (Y23 != Y24))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y12, Y27) & (![Y30 : obj] : ~(p_r(Y30, Y27) & p_r(i_b, Y30))) & p_r(Y12, Y28) & (![Y31 : obj] : ~(p_r(Y31, Y28) & p_r(i_b, Y31))) & p_r(Y12, Y29) & (![Y32 : obj] : ~(p_r(Y32, Y29) & p_r(i_b, Y32)))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & named(Z33) & $true & $true) => (X11 = Y12)))).
tff(ax_5, axiom, (![X34 : obj, Y35 : obj, Z56 : obj] : ((named(X34) & named(Y35) & ((?[Y36 : obj, Y37 : obj] : (p_s(Y36, X34) & (?[V38 : dat] : ($false & dt_string(V38))) & p_s(Y37, X34) & (?[V39 : dat] : ($false & dt_string(V39))) & (Y36 != Y37))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(Y40, X34) & (?[V43 : dat] : ($false & dt_string(V43))) & p_s(Y41, X34) & (?[V44 : dat] : ($false & dt_string(V44))) & p_s(Y42, X34) & (?[V45 : dat] : ($false & dt_string(V45)))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & ((?[Y46 : obj, Y47 : obj] : (p_s(Y46, Y35) & (?[V48 : dat] : ($false & dt_string(V48))) & p_s(Y47, Y35) & (?[V49 : dat] : ($false & dt_string(V49))) & (Y46 != Y47))) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_s(Y50, Y35) & (?[V53 : dat] : ($false & dt_string(V53))) & p_s(Y51, Y35) & (?[V54 : dat] : ($false & dt_string(V54))) & p_s(Y52, Y35) & (?[V55 : dat] : ($false & dt_string(V55)))) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52))))) & named(Z56) & p_s(Z56, X34) & p_s(Z56, Y35)) => (X34 = Y35)))).
tff(ax_6, axiom, (![X57 : obj, Y58 : obj, Z59 : obj] : ((named(X57) & named(Y58) & (p_s(i_a, X57) | ((X57 = i_a))) & (p_s(i_a, Y58) | ((Y58 = i_a))) & named(Z59) & p_s(Z59, X57) & p_s(Z59, Y58)) => (X57 = Y58)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
