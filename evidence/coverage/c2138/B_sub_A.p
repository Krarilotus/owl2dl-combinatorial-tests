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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (?[V3 : dat] : (dp_d(X1, V3) & (~(((V3 = lit_int_1))))))))).
tff(ax_2, axiom, (![V4 : dat] : (dt_def_dt(V4) <=> (((V4 = lit_int_0) | (V4 = lit_int_1)) & ((V4 = lit_int_0)))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z11 : obj] : ((named(X5) & named(Y6) & (?[Y7 : obj] : (p_r(Y7, X5) & (![Y8 : obj] : ~(p_r(Y8, Y7) & p_r(i_b, Y8))))) & (?[Y9 : obj] : (p_r(Y9, Y6) & (![Y10 : obj] : ~(p_r(Y10, Y9) & p_r(i_b, Y10))))) & named(Z11) & p_s(Z11, X5) & p_s(Z11, Y6)) => (X5 = Y6)))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj, Z38 : obj] : ((named(X12) & named(Y13) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, X12) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y14, Y17) & p_s(Y17, i_b) & p_r(Y14, Y18) & p_s(Y18, i_b) & p_r(Y14, Y19) & p_s(Y19, i_b)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & p_s(Y15, X12) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y15, Y20) & p_s(Y20, i_b) & p_r(Y15, Y21) & p_s(Y21, i_b) & p_r(Y15, Y22) & p_s(Y22, i_b)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & p_s(Y16, X12) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y16, Y23) & p_s(Y23, i_b) & p_r(Y16, Y24) & p_s(Y24, i_b) & p_r(Y16, Y25) & p_s(Y25, i_b)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y26, Y13) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y26, Y29) & p_s(Y29, i_b) & p_r(Y26, Y30) & p_s(Y30, i_b) & p_r(Y26, Y31) & p_s(Y31, i_b)) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_s(Y27, Y13) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y27, Y32) & p_s(Y32, i_b) & p_r(Y27, Y33) & p_s(Y33, i_b) & p_r(Y27, Y34) & p_s(Y34, i_b)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))) & p_s(Y28, Y13) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y28, Y35) & p_s(Y35, i_b) & p_r(Y28, Y36) & p_s(Y36, i_b) & p_r(Y28, Y37) & p_s(Y37, i_b)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & named(Z38) & p_s(Z38, X12) & p_s(Z38, Y13)) => (X12 = Y13)))).
tff(ax_5, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
