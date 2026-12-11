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
tff(ax_1, axiom, (![X1 : obj] : ~((![V2 : dat] : (dp_d(X1, V2) => (dt_integer(V2) & dt_int_le0(V2)))) & p_s(X1, i_a)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => ($true & (![Y5 : obj] : ~(p_r(Y5, X3) & (![Y6 : obj] : (p_s(Y6, Y5) => $true)))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_s(Y8, X7) => ($false & p_r(i_b, Y8))))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Y11 : obj] : ((p_s(Y10, X9) & p_s(Y11, X9)) => (Y10 = Y11)))).
tff(ax_5, axiom, (![X12 : obj, V13 : dat] : (dp_d(X12, V13) <=> $false))).
tff(ax_6, axiom, (![X14 : obj, Y15 : obj, Z36 : obj, W37 : dat] : ((named(X14) & named(Y15) & ((?[Y16 : obj, Y17 : obj] : (p_s(Y16, X14) & (?[Y18 : obj] : (p_s(Y18, Y16) & p_r(i_a, Y18))) & p_s(Y17, X14) & (?[Y19 : obj] : (p_s(Y19, Y17) & p_r(i_a, Y19))) & (Y16 != Y17))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, X14) & (?[Y23 : obj] : (p_s(Y23, Y20) & p_r(i_a, Y23))) & p_s(Y21, X14) & (?[Y24 : obj] : (p_s(Y24, Y21) & p_r(i_a, Y24))) & p_s(Y22, X14) & (?[Y25 : obj] : (p_s(Y25, Y22) & p_r(i_a, Y25)))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & ((?[Y26 : obj, Y27 : obj] : (p_s(Y26, Y15) & (?[Y28 : obj] : (p_s(Y28, Y26) & p_r(i_a, Y28))) & p_s(Y27, Y15) & (?[Y29 : obj] : (p_s(Y29, Y27) & p_r(i_a, Y29))) & (Y26 != Y27))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, Y15) & (?[Y33 : obj] : (p_s(Y33, Y30) & p_r(i_a, Y33))) & p_s(Y31, Y15) & (?[Y34 : obj] : (p_s(Y34, Y31) & p_r(i_a, Y34))) & p_s(Y32, Y15) & (?[Y35 : obj] : (p_s(Y35, Y32) & p_r(i_a, Y35)))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & named(Z36) & p_s(X14, Z36) & p_s(Y15, Z36) & dp_d(X14, W37) & dp_d(Y15, W37)) => (X14 = Y15)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
