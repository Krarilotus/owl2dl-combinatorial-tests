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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (?[Y3 : obj] : (p_r(Y3, X1) & (?[V4 : dat, V5 : dat] : ($false & dt_string(V4) & $false & dt_string(V5) & (V4 != V5)))))))).
tff(ax_2, axiom, (![X6 : obj, Y7 : obj] : ($false => (?[Y8 : obj, Y9 : obj] : (p_r(Y8, Y7) & p_r(Y8, Y8) & p_r(Y9, Y7) & p_r(Y9, Y9) & (Y8 != Y9)))))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj] : (p_s(Y11, X10) => p_s(X10, Y11)))).
tff(ax_4, axiom, (![X12 : obj, V13 : dat] : (dp_d(X12, V13) => (((V13 = lit_int_0)) | (dt_integer(V13) & dt_int_le0(V13)))))).
tff(ax_5, axiom, (![V14 : dat] : (dt_def_dt(V14) <=> (((V14 = lit_int_0) | (V14 = lit_int_1)) & dt_integer(V14))))).
tff(ax_6, axiom, (![X15 : obj, Y16 : obj, Z35 : obj, W36 : dat] : ((named(X15) & named(Y16) & ((?[Y17 : obj] : (p_s(Y17, X15) & (![Y18 : obj, Y19 : obj] : ((p_s(Y17, Y18) & p_r(Y18, Y18) & p_s(Y17, Y19) & p_r(Y19, Y19)) => ((Y18 = Y19)))))) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, X15) & (![Y22 : obj, Y23 : obj] : ((p_s(Y20, Y22) & p_r(Y22, Y22) & p_s(Y20, Y23) & p_r(Y23, Y23)) => ((Y22 = Y23)))) & p_s(Y21, X15) & (![Y24 : obj, Y25 : obj] : ((p_s(Y21, Y24) & p_r(Y24, Y24) & p_s(Y21, Y25) & p_r(Y25, Y25)) => ((Y24 = Y25))))) => ((Y20 = Y21))))) & ((?[Y26 : obj] : (p_s(Y26, Y16) & (![Y27 : obj, Y28 : obj] : ((p_s(Y26, Y27) & p_r(Y27, Y27) & p_s(Y26, Y28) & p_r(Y28, Y28)) => ((Y27 = Y28)))))) & (![Y29 : obj, Y30 : obj] : ((p_s(Y29, Y16) & (![Y31 : obj, Y32 : obj] : ((p_s(Y29, Y31) & p_r(Y31, Y31) & p_s(Y29, Y32) & p_r(Y32, Y32)) => ((Y31 = Y32)))) & p_s(Y30, Y16) & (![Y33 : obj, Y34 : obj] : ((p_s(Y30, Y33) & p_r(Y33, Y33) & p_s(Y30, Y34) & p_r(Y34, Y34)) => ((Y33 = Y34))))) => ((Y29 = Y30))))) & named(Z35) & p_r(Z35, X15) & p_r(Z35, Y16) & dp_d(X15, W36) & dp_d(Y16, W36)) => (X15 = Y16)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
