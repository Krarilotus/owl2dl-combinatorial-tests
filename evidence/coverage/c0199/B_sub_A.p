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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ($false | (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_r(Y2, X1) & p_r(Y2, Y2) & p_r(Y3, X1) & p_r(Y3, Y3) & p_r(Y4, X1) & p_r(Y4, Y4)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))))))).
tff(ax_2, axiom, (![X5 : obj] : ~($false & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, X5) & p_r(Y6, Y6) & p_r(Y7, X5) & p_r(Y7, Y7) & p_r(Y8, X5) & p_r(Y8, Y8)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : ~(p_r(X9, Y10) & p_r(Y10, X9)))).
tff(ax_4, axiom, (![X11 : obj, V12 : dat] : (dp_d(X11, V12) => ($true & (![Y13 : obj] : ~(p_s(X11, Y13) & (![Y14 : obj] : ~(p_r(Y13, Y14) & $false)))))))).
tff(ax_5, axiom, (![X15 : obj, V16 : dat] : (dp_d(X15, V16) => (((V16 = lit_int_0) | (V16 = lit_int_1)) & dt_string(V16))))).
tff(ax_6, axiom, (![X17 : obj, Y18 : obj, Z39 : obj, W40 : dat] : ((named(X17) & named(Y18) & ((?[Y19 : obj, Y20 : obj] : (p_s(Y19, X17) & (![Y21 : obj] : ($false => c_B(Y21))) & p_s(Y20, X17) & (![Y22 : obj] : ($false => c_B(Y22))) & (Y19 != Y20))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, X17) & (![Y26 : obj] : ($false => c_B(Y26))) & p_s(Y24, X17) & (![Y27 : obj] : ($false => c_B(Y27))) & p_s(Y25, X17) & (![Y28 : obj] : ($false => c_B(Y28)))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & ((?[Y29 : obj, Y30 : obj] : (p_s(Y29, Y18) & (![Y31 : obj] : ($false => c_B(Y31))) & p_s(Y30, Y18) & (![Y32 : obj] : ($false => c_B(Y32))) & (Y29 != Y30))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y33, Y18) & (![Y36 : obj] : ($false => c_B(Y36))) & p_s(Y34, Y18) & (![Y37 : obj] : ($false => c_B(Y37))) & p_s(Y35, Y18) & (![Y38 : obj] : ($false => c_B(Y38)))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & named(Z39) & p_s(Z39, X17) & p_s(Z39, Y18) & dp_d(X17, W40) & dp_d(Y18, W40)) => (X17 = Y18)))).
tff(ax_7, axiom, (?[Y41 : obj] : (p_s(i_b, Y41) & ((?[Y42 : obj] : (p_s(Y41, Y42) & p_r(i_a, Y42))) & (![Y43 : obj, Y44 : obj] : ((p_s(Y41, Y43) & p_r(i_a, Y43) & p_s(Y41, Y44) & p_r(i_a, Y44)) => ((Y43 = Y44)))))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
