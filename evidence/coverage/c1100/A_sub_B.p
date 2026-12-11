% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => (?[Y3 : obj] : (p_r(Y3, X1) & ((?[Y4 : obj, Y5 : obj] : (p_s(Y3, Y4) & c_B(Y4) & p_s(Y3, Y5) & c_B(Y5) & (Y4 != Y5))) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y3, Y6) & c_B(Y6) & p_s(Y3, Y7) & c_B(Y7) & p_s(Y3, Y8) & c_B(Y8)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : (p_r(Y10, X9) => ((?[Y11 : obj, Y12 : obj] : (p_r(Y11, X9) & (![V13 : dat] : ($false => (dt_integer(V13) & dt_int_le0(V13)))) & p_r(Y12, X9) & (![V14 : dat] : ($false => (dt_integer(V14) & dt_int_le0(V14)))) & (Y11 != Y12))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, X9) & (![V18 : dat] : ($false => (dt_integer(V18) & dt_int_le0(V18)))) & p_r(Y16, X9) & (![V19 : dat] : ($false => (dt_integer(V19) & dt_int_le0(V19)))) & p_r(Y17, X9) & (![V20 : dat] : ($false => (dt_integer(V20) & dt_int_le0(V20))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
tff(ax_3, axiom, (![X21 : obj, Y22 : obj] : ($false => (?[Y23 : obj, Y24 : obj] : (p_r(Y22, Y23) & (![Y25 : obj, Y26 : obj] : ((p_r(Y25, Y23) & p_r(Y25, i_b) & p_r(Y26, Y23) & p_r(Y26, i_b)) => ((Y25 = Y26)))) & p_r(Y22, Y24) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y24) & p_r(Y27, i_b) & p_r(Y28, Y24) & p_r(Y28, i_b)) => ((Y27 = Y28)))) & (Y23 != Y24)))))).
tff(ax_4, axiom, (![X29 : obj] : ~(p_r(X29, X29)))).
tff(ax_5, axiom, (![V30 : dat] : (dt_def_dt(V30) <=> (((V30 = lit_int_1)) | dt_string(V30))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
