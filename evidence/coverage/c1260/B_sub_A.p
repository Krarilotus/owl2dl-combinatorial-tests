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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ((?[Y3 : obj, Y4 : obj] : (p_s(Y3, X1) & (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_s(Y3, Y5) & ((Y5 = i_a) | (Y5 = i_b)) & p_s(Y3, Y6) & ((Y6 = i_a) | (Y6 = i_b)) & p_s(Y3, Y7) & ((Y7 = i_a) | (Y7 = i_b))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))) & p_s(Y4, X1) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(Y4, Y8) & ((Y8 = i_a) | (Y8 = i_b)) & p_s(Y4, Y9) & ((Y9 = i_a) | (Y9 = i_b)) & p_s(Y4, Y10) & ((Y10 = i_a) | (Y10 = i_b))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))) & (Y3 != Y4))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y11, X1) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y11, Y14) & ((Y14 = i_a) | (Y14 = i_b)) & p_s(Y11, Y15) & ((Y15 = i_a) | (Y15 = i_b)) & p_s(Y11, Y16) & ((Y16 = i_a) | (Y16 = i_b))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & p_s(Y12, X1) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y12, Y17) & ((Y17 = i_a) | (Y17 = i_b)) & p_s(Y12, Y18) & ((Y18 = i_a) | (Y18 = i_b)) & p_s(Y12, Y19) & ((Y19 = i_a) | (Y19 = i_b))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & p_s(Y13, X1) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y13, Y20) & ((Y20 = i_a) | (Y20 = i_b)) & p_s(Y13, Y21) & ((Y21 = i_a) | (Y21 = i_b)) & p_s(Y13, Y22) & ((Y22 = i_a) | (Y22 = i_b))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
tff(ax_2, axiom, (![X23 : obj, Y24 : obj] : (p_s(Y24, X23) => ((?[Y25 : obj, Y26 : obj] : (p_r(Y24, Y25) & (![Y27 : obj] : ($true => ((Y27 = i_a) | (Y27 = i_b)))) & p_r(Y24, Y26) & (![Y28 : obj] : ($true => ((Y28 = i_a) | (Y28 = i_b)))) & (Y25 != Y26))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y24, Y29) & (![Y32 : obj] : ($true => ((Y32 = i_a) | (Y32 = i_b)))) & p_r(Y24, Y30) & (![Y33 : obj] : ($true => ((Y33 = i_a) | (Y33 = i_b)))) & p_r(Y24, Y31) & (![Y34 : obj] : ($true => ((Y34 = i_a) | (Y34 = i_b))))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))))))).
tff(ax_3, axiom, (![X35 : obj, Y36 : obj] : ($true => $true))).
tff(ax_4, axiom, (![X37 : obj, V38 : dat] : (dp_d(X37, V38) => $true))).
tff(ax_5, axiom, (![V39 : dat] : (dt_def_dt(V39) <=> (((V39 = lit_int_1)) | dt_integer(V39))))).
tff(ax_6, axiom, (![X40 : obj, Y41 : obj, Z44 : obj] : ((named(X40) & named(Y41) & (~((?[V42 : dat] : (dp_d(X40, V42) & ((V42 = lit_int_0)))))) & (~((?[V43 : dat] : (dp_d(Y41, V43) & ((V43 = lit_int_0)))))) & named(Z44) & p_r(Z44, X40) & p_r(Z44, Y41)) => (X40 = Y41)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
