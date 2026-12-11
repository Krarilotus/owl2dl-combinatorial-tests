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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ((?[Y3 : obj] : (p_s(Y3, X1) & (?[V4 : dat, V5 : dat] : (dp_d(Y3, V4) & (dt_integer(V4) & dt_int_ge1(V4)) & dp_d(Y3, V5) & (dt_integer(V5) & dt_int_ge1(V5)) & (V4 != V5))))) & (![Y6 : obj, Y7 : obj] : ((p_s(Y6, X1) & (?[V8 : dat, V9 : dat] : (dp_d(Y6, V8) & (dt_integer(V8) & dt_int_ge1(V8)) & dp_d(Y6, V9) & (dt_integer(V9) & dt_int_ge1(V9)) & (V8 != V9))) & p_s(Y7, X1) & (?[V10 : dat, V11 : dat] : (dp_d(Y7, V10) & (dt_integer(V10) & dt_int_ge1(V10)) & dp_d(Y7, V11) & (dt_integer(V11) & dt_int_ge1(V11)) & (V10 != V11)))) => ((Y6 = Y7)))))))).
tff(ax_2, axiom, (![X12 : obj, Y13 : obj] : (p_r(Y13, X12) => (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y13, Y14) & (?[Y17 : obj] : (p_r(Y17, Y14) & c_B(Y17))) & p_r(Y13, Y15) & (?[Y18 : obj] : (p_r(Y18, Y15) & c_B(Y18))) & p_r(Y13, Y16) & (?[Y19 : obj] : (p_r(Y19, Y16) & c_B(Y19)))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))))).
tff(ax_3, axiom, (![X20 : obj, Y21 : obj, Y22 : obj] : ((p_s(X20, Y21) & p_s(X20, Y22)) => (Y21 = Y22)))).
tff(ax_4, axiom, (![X23 : obj, V24 : dat] : ~(dp_d(X23, V24) & $false))).
tff(ax_5, axiom, (![V25 : dat] : (dt_def_dt(V25) <=> dt_string(V25)))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z32 : obj] : ((named(X26) & named(Y27) & (![Y28 : obj] : (p_r(X26, Y28) => (?[Y29 : obj] : (p_r(Y29, Y28) & dp_d(Y29, lit_int_0))))) & (![Y30 : obj] : (p_r(Y27, Y30) => (?[Y31 : obj] : (p_r(Y31, Y30) & dp_d(Y31, lit_int_0))))) & named(Z32) & p_s(X26, Z32) & p_s(Y27, Z32)) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
