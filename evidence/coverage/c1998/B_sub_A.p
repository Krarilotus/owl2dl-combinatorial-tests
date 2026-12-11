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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (?[Y3 : obj, Y4 : obj] : (p_r(X1, Y3) & (?[Y5 : obj] : (p_s(Y5, Y3) & p_r(i_b, Y5))) & p_r(X1, Y4) & (?[Y6 : obj] : (p_s(Y6, Y4) & p_r(i_b, Y6))) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X7 : obj, V8 : dat] : ($false => $true))).
tff(ax_3, axiom, (![X9 : obj, V10 : dat] : ($false => (?[V11 : dat] : ($false & (~(((V11 = lit_int_1))))))))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj, Z38 : obj, W39 : dat] : ((named(X12) & named(Y13) & ((?[Y14 : obj] : (p_r(X12, Y14) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y14, Y15) & p_s(Y15, i_a) & p_s(Y14, Y16) & p_s(Y16, i_a) & p_s(Y14, Y17) & p_s(Y17, i_a)) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))) & (![Y18 : obj, Y19 : obj] : ((p_r(X12, Y18) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y18, Y20) & p_s(Y20, i_a) & p_s(Y18, Y21) & p_s(Y21, i_a) & p_s(Y18, Y22) & p_s(Y22, i_a)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & p_r(X12, Y19) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y19, Y23) & p_s(Y23, i_a) & p_s(Y19, Y24) & p_s(Y24, i_a) & p_s(Y19, Y25) & p_s(Y25, i_a)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) => ((Y18 = Y19))))) & ((?[Y26 : obj] : (p_r(Y13, Y26) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y26, Y27) & p_s(Y27, i_a) & p_s(Y26, Y28) & p_s(Y28, i_a) & p_s(Y26, Y29) & p_s(Y29, i_a)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))))) & (![Y30 : obj, Y31 : obj] : ((p_r(Y13, Y30) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y30, Y32) & p_s(Y32, i_a) & p_s(Y30, Y33) & p_s(Y33, i_a) & p_s(Y30, Y34) & p_s(Y34, i_a)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))) & p_r(Y13, Y31) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y31, Y35) & p_s(Y35, i_a) & p_s(Y31, Y36) & p_s(Y36, i_a) & p_s(Y31, Y37) & p_s(Y37, i_a)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) => ((Y30 = Y31))))) & named(Z38) & p_r(X12, Z38) & p_r(Y13, Z38) & dp_d(X12, W39) & dp_d(Y13, W39)) => (X12 = Y13)))).
tff(ax_5, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
