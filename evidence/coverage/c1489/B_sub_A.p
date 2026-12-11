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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) <=> p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => (![Y5 : obj, Y6 : obj] : ((p_s(Y4, Y5) & (?[Y7 : obj, Y8 : obj] : (p_s(Y5, Y7) & p_r(Y7, i_a) & p_s(Y5, Y8) & p_r(Y8, i_a) & (Y7 != Y8))) & p_s(Y4, Y6) & (?[Y9 : obj, Y10 : obj] : (p_s(Y6, Y9) & p_r(Y9, i_a) & p_s(Y6, Y10) & p_r(Y10, i_a) & (Y9 != Y10)))) => ((Y5 = Y6))))))).
tff(ax_3, axiom, (![X11 : obj] : ~(p_s(X11, X11)))).
tff(ax_4, axiom, (![X12 : obj, V13 : dat] : ($false => (![Y14 : obj] : ~(p_r(Y14, X12) & ((?[Y15 : obj, Y16 : obj] : (p_s(Y14, Y15) & $false & p_s(Y14, Y16) & $false & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y14, Y17) & $false & p_s(Y14, Y18) & $false & p_s(Y14, Y19) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z32 : obj, W33 : dat] : ((named(X20) & named(Y21) & (~(((?[Y22 : obj, Y23 : obj] : (p_s(Y22, X20) & p_r(Y22, Y22) & p_s(Y23, X20) & p_r(Y23, Y23) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, X20) & p_r(Y24, Y24) & p_s(Y25, X20) & p_r(Y25, Y25) & p_s(Y26, X20) & p_r(Y26, Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))))) & (~(((?[Y27 : obj, Y28 : obj] : (p_s(Y27, Y21) & p_r(Y27, Y27) & p_s(Y28, Y21) & p_r(Y28, Y28) & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y29, Y21) & p_r(Y29, Y29) & p_s(Y30, Y21) & p_r(Y30, Y30) & p_s(Y31, Y21) & p_r(Y31, Y31)) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))))) & named(Z32) & p_r(Z32, X20) & p_r(Z32, Y21) & dp_d(X20, W33) & dp_d(Y21, W33)) => (X20 = Y21)))).
tff(ax_6, axiom, (![X34 : obj, Y35 : obj, Z36 : obj] : ((named(X34) & named(Y35) & (p_s(X34, i_b) & p_r(i_a, X34)) & (p_s(Y35, i_b) & p_r(i_a, Y35)) & named(Z36) & $true & $true) => (X34 = Y35)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
