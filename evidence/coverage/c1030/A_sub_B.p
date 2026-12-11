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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => ($true & (![V3 : dat] : ~($false & (~(dt_integer(V3))))))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => (![Y6 : obj] : ~(p_r(Y6, X4) & (![Y7 : obj, Y8 : obj] : ((p_s(Y6, Y7) & p_r(Y7, i_b) & p_s(Y6, Y8) & p_r(Y8, i_b)) => ((Y7 = Y8))))))))).
tff(ax_3, axiom, (![X9 : obj, V10 : dat] : ($false => $true))).
tff(ax_4, axiom, (![V11 : dat] : (dt_def_dt(V11) <=> (((V11 = lit_int_0) | (V11 = lit_int_1)) | ((V11 = lit_int_0)))))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, W44 : dat] : ((named(X12) & named(Y13) & ((?[Y14 : obj, Y15 : obj] : (p_s(X12, Y14) & (?[Y16 : obj, Y17 : obj] : (p_s(Y14, Y16) & ((Y16 = i_b)) & p_s(Y14, Y17) & ((Y17 = i_b)) & (Y16 != Y17))) & p_s(X12, Y15) & (?[Y18 : obj, Y19 : obj] : (p_s(Y15, Y18) & ((Y18 = i_b)) & p_s(Y15, Y19) & ((Y19 = i_b)) & (Y18 != Y19))) & (Y14 != Y15))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(X12, Y20) & (?[Y23 : obj, Y24 : obj] : (p_s(Y20, Y23) & ((Y23 = i_b)) & p_s(Y20, Y24) & ((Y24 = i_b)) & (Y23 != Y24))) & p_s(X12, Y21) & (?[Y25 : obj, Y26 : obj] : (p_s(Y21, Y25) & ((Y25 = i_b)) & p_s(Y21, Y26) & ((Y26 = i_b)) & (Y25 != Y26))) & p_s(X12, Y22) & (?[Y27 : obj, Y28 : obj] : (p_s(Y22, Y27) & ((Y27 = i_b)) & p_s(Y22, Y28) & ((Y28 = i_b)) & (Y27 != Y28)))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & ((?[Y29 : obj, Y30 : obj] : (p_s(Y13, Y29) & (?[Y31 : obj, Y32 : obj] : (p_s(Y29, Y31) & ((Y31 = i_b)) & p_s(Y29, Y32) & ((Y32 = i_b)) & (Y31 != Y32))) & p_s(Y13, Y30) & (?[Y33 : obj, Y34 : obj] : (p_s(Y30, Y33) & ((Y33 = i_b)) & p_s(Y30, Y34) & ((Y34 = i_b)) & (Y33 != Y34))) & (Y29 != Y30))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y13, Y35) & (?[Y38 : obj, Y39 : obj] : (p_s(Y35, Y38) & ((Y38 = i_b)) & p_s(Y35, Y39) & ((Y39 = i_b)) & (Y38 != Y39))) & p_s(Y13, Y36) & (?[Y40 : obj, Y41 : obj] : (p_s(Y36, Y40) & ((Y40 = i_b)) & p_s(Y36, Y41) & ((Y41 = i_b)) & (Y40 != Y41))) & p_s(Y13, Y37) & (?[Y42 : obj, Y43 : obj] : (p_s(Y37, Y42) & ((Y42 = i_b)) & p_s(Y37, Y43) & ((Y43 = i_b)) & (Y42 != Y43)))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & dp_d(X12, W44) & dp_d(Y13, W44)) => (X12 = Y13)))).
tff(ax_6, axiom, dp_d(i_b, lit_int_0)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
