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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => p_r(X3, Y4)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z15 : obj, W16 : dat] : ((named(X5) & named(Y6) & (?[Y7 : obj, Y8 : obj] : (p_r(X5, Y7) & (![V9 : dat] : ~($false & (dt_integer(V9) & dt_int_le0(V9)))) & p_r(X5, Y8) & (![V10 : dat] : ~($false & (dt_integer(V10) & dt_int_le0(V10)))) & (Y7 != Y8))) & (?[Y11 : obj, Y12 : obj] : (p_r(Y6, Y11) & (![V13 : dat] : ~($false & (dt_integer(V13) & dt_int_le0(V13)))) & p_r(Y6, Y12) & (![V14 : dat] : ~($false & (dt_integer(V14) & dt_int_le0(V14)))) & (Y11 != Y12))) & named(Z15) & p_r(Z15, X5) & p_r(Z15, Y6) & dp_d(X5, W16) & dp_d(Y6, W16)) => (X5 = Y6)))).
tff(ax_4, axiom, ((?[Y17 : obj, Y18 : obj] : (p_s(i_b, Y17) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_r(Y19, Y17) & p_r(Y19, i_a) & p_r(Y20, Y17) & p_r(Y20, i_a) & p_r(Y21, Y17) & p_r(Y21, i_a)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))) & p_s(i_b, Y18) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y22, Y18) & p_r(Y22, i_a) & p_r(Y23, Y18) & p_r(Y23, i_a) & p_r(Y24, Y18) & p_r(Y24, i_a)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & (Y17 != Y18))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(i_b, Y25) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y28, Y25) & p_r(Y28, i_a) & p_r(Y29, Y25) & p_r(Y29, i_a) & p_r(Y30, Y25) & p_r(Y30, i_a)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & p_s(i_b, Y26) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y31, Y26) & p_r(Y31, i_a) & p_r(Y32, Y26) & p_r(Y32, i_a) & p_r(Y33, Y26) & p_r(Y33, i_a)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))) & p_s(i_b, Y27) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y34, Y27) & p_r(Y34, i_a) & p_r(Y35, Y27) & p_r(Y35, i_a) & p_r(Y36, Y27) & p_r(Y36, i_a)) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))).
tff(ax_5, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
