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
tff(ax_1, axiom, (![X1 : obj] : ~((?[V2 : dat] : ($false & ((V2 = lit_int_0) | (V2 = lit_int_1)))) & $false))).
tff(ax_2, axiom, (![X3 : obj] : (c_A(X3) <=> (c_B(X3) | (![Y4 : obj] : (p_r(Y4, X3) => p_r(i_b, Y4))))))).
tff(ax_3, axiom, (![X5 : obj] : ~(c_B(X5) & (![Y6 : obj] : (p_r(Y6, X5) => p_r(i_b, Y6)))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) <=> p_s(Y8, X7)))).
tff(ax_5, axiom, (![X9 : obj, Y10 : obj] : (p_r(X9, Y10) => (?[Y11 : obj] : ($true & (![Y12 : obj, Y13 : obj] : ((p_s(Y12, Y11) & dp_d(Y12, lit_int_0) & p_s(Y13, Y11) & dp_d(Y13, lit_int_0)) => ((Y12 = Y13))))))))).
tff(ax_6, axiom, (![X14 : obj, Y15 : obj, Z32 : obj] : ((named(X14) & named(Y15) & (![Y16 : obj, Y17 : obj] : ((p_r(X14, Y16) & ((?[Y18 : obj] : (p_s(Y18, Y16) & $false)) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y16) & $false & p_s(Y20, Y16) & $false) => ((Y19 = Y20))))) & p_r(X14, Y17) & ((?[Y21 : obj] : (p_s(Y21, Y17) & $false)) & (![Y22 : obj, Y23 : obj] : ((p_s(Y22, Y17) & $false & p_s(Y23, Y17) & $false) => ((Y22 = Y23)))))) => ((Y16 = Y17)))) & (![Y24 : obj, Y25 : obj] : ((p_r(Y15, Y24) & ((?[Y26 : obj] : (p_s(Y26, Y24) & $false)) & (![Y27 : obj, Y28 : obj] : ((p_s(Y27, Y24) & $false & p_s(Y28, Y24) & $false) => ((Y27 = Y28))))) & p_r(Y15, Y25) & ((?[Y29 : obj] : (p_s(Y29, Y25) & $false)) & (![Y30 : obj, Y31 : obj] : ((p_s(Y30, Y25) & $false & p_s(Y31, Y25) & $false) => ((Y30 = Y31)))))) => ((Y24 = Y25)))) & named(Z32) & $true & $true) => (X14 = Y15)))).
tff(ax_7, axiom, (![X33 : obj, Y34 : obj, W39 : dat] : ((named(X33) & named(Y34) & ($true & (![Y35 : obj] : ~(p_r(X33, Y35) & (![V36 : dat] : ~($false & ((V36 = lit_int_0) | (V36 = lit_int_1))))))) & ($true & (![Y37 : obj] : ~(p_r(Y34, Y37) & (![V38 : dat] : ~($false & ((V38 = lit_int_0) | (V38 = lit_int_1))))))) & dp_d(X33, W39) & dp_d(Y34, W39)) => (X33 = Y34)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
