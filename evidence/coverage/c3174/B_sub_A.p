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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![Y3 : obj] : (p_r(X1, Y3) => ((?[Y4 : obj] : (p_s(Y4, Y3) & p_s(Y4, i_b))) & (![Y5 : obj, Y6 : obj] : ((p_s(Y5, Y3) & p_s(Y5, i_b) & p_s(Y6, Y3) & p_s(Y6, i_b)) => ((Y5 = Y6)))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => (![Y9 : obj] : (p_r(Y8, Y9) => ((?[Y10 : obj] : (p_r(Y9, Y10) & $true)) & (![Y11 : obj, Y12 : obj] : ((p_r(Y9, Y11) & $true & p_r(Y9, Y12) & $true) => ((Y11 = Y12)))))))))).
tff(ax_3, axiom, (![X13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y14, X13) & p_s(Y15, X13)) => (Y14 = Y15)))).
tff(ax_4, axiom, (![X16 : obj] : ~(p_r(X16, X16)))).
tff(ax_5, axiom, (![X17 : obj, V18 : dat] : ~(dp_d(X17, V18) & $false))).
tff(ax_6, axiom, (![X19 : obj, Y20 : obj, Z45 : obj] : ((named(X19) & named(Y20) & ((?[Y21 : obj] : (p_s(X19, Y21) & ((?[Y22 : obj] : (p_s(Y22, Y21) & dp_d(Y22, lit_int_1))) & (![Y23 : obj, Y24 : obj] : ((p_s(Y23, Y21) & dp_d(Y23, lit_int_1) & p_s(Y24, Y21) & dp_d(Y24, lit_int_1)) => ((Y23 = Y24))))))) & (![Y25 : obj, Y26 : obj] : ((p_s(X19, Y25) & ((?[Y27 : obj] : (p_s(Y27, Y25) & dp_d(Y27, lit_int_1))) & (![Y28 : obj, Y29 : obj] : ((p_s(Y28, Y25) & dp_d(Y28, lit_int_1) & p_s(Y29, Y25) & dp_d(Y29, lit_int_1)) => ((Y28 = Y29))))) & p_s(X19, Y26) & ((?[Y30 : obj] : (p_s(Y30, Y26) & dp_d(Y30, lit_int_1))) & (![Y31 : obj, Y32 : obj] : ((p_s(Y31, Y26) & dp_d(Y31, lit_int_1) & p_s(Y32, Y26) & dp_d(Y32, lit_int_1)) => ((Y31 = Y32)))))) => ((Y25 = Y26))))) & ((?[Y33 : obj] : (p_s(Y20, Y33) & ((?[Y34 : obj] : (p_s(Y34, Y33) & dp_d(Y34, lit_int_1))) & (![Y35 : obj, Y36 : obj] : ((p_s(Y35, Y33) & dp_d(Y35, lit_int_1) & p_s(Y36, Y33) & dp_d(Y36, lit_int_1)) => ((Y35 = Y36))))))) & (![Y37 : obj, Y38 : obj] : ((p_s(Y20, Y37) & ((?[Y39 : obj] : (p_s(Y39, Y37) & dp_d(Y39, lit_int_1))) & (![Y40 : obj, Y41 : obj] : ((p_s(Y40, Y37) & dp_d(Y40, lit_int_1) & p_s(Y41, Y37) & dp_d(Y41, lit_int_1)) => ((Y40 = Y41))))) & p_s(Y20, Y38) & ((?[Y42 : obj] : (p_s(Y42, Y38) & dp_d(Y42, lit_int_1))) & (![Y43 : obj, Y44 : obj] : ((p_s(Y43, Y38) & dp_d(Y43, lit_int_1) & p_s(Y44, Y38) & dp_d(Y44, lit_int_1)) => ((Y43 = Y44)))))) => ((Y37 = Y38))))) & named(Z45) & $true & $true) => (X19 = Y20)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
