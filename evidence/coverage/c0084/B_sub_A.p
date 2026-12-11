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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_r(X3, X3)))).
tff(ax_3, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) => $true))).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj, Z16 : obj, W17 : dat] : ((named(X6) & named(Y7) & (?[Y8 : obj] : (p_r(Y8, X6) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y8, Y9) & p_s(Y9, Y9) & p_r(Y8, Y10) & p_s(Y10, Y10) & p_r(Y8, Y11) & p_s(Y11, Y11)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))))) & (?[Y12 : obj] : (p_r(Y12, Y7) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y12, Y13) & p_s(Y13, Y13) & p_r(Y12, Y14) & p_s(Y14, Y14) & p_r(Y12, Y15) & p_s(Y15, Y15)) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))) & named(Z16) & p_s(Z16, X6) & p_s(Z16, Y7) & dp_d(X6, W17) & dp_d(Y7, W17)) => (X6 = Y7)))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, Z24 : obj, W25 : dat] : ((named(X18) & named(Y19) & (~((?[V20 : dat, V21 : dat] : (dp_d(X18, V20) & dt_string(V20) & dp_d(X18, V21) & dt_string(V21) & (V20 != V21))))) & (~((?[V22 : dat, V23 : dat] : (dp_d(Y19, V22) & dt_string(V22) & dp_d(Y19, V23) & dt_string(V23) & (V22 != V23))))) & named(Z24) & $true & $true & dp_d(X18, W25) & dp_d(Y19, W25)) => (X18 = Y19)))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z40 : obj] : ((named(X26) & named(Y27) & (![Y28 : obj, Y29 : obj] : ((p_s(Y28, X26) & (?[V30 : dat, V31 : dat] : (dp_d(Y28, V30) & (dt_integer(V30) & dt_int_le0(V30)) & dp_d(Y28, V31) & (dt_integer(V31) & dt_int_le0(V31)) & (V30 != V31))) & p_s(Y29, X26) & (?[V32 : dat, V33 : dat] : (dp_d(Y29, V32) & (dt_integer(V32) & dt_int_le0(V32)) & dp_d(Y29, V33) & (dt_integer(V33) & dt_int_le0(V33)) & (V32 != V33)))) => ((Y28 = Y29)))) & (![Y34 : obj, Y35 : obj] : ((p_s(Y34, Y27) & (?[V36 : dat, V37 : dat] : (dp_d(Y34, V36) & (dt_integer(V36) & dt_int_le0(V36)) & dp_d(Y34, V37) & (dt_integer(V37) & dt_int_le0(V37)) & (V36 != V37))) & p_s(Y35, Y27) & (?[V38 : dat, V39 : dat] : (dp_d(Y35, V38) & (dt_integer(V38) & dt_int_le0(V38)) & dp_d(Y35, V39) & (dt_integer(V39) & dt_int_le0(V39)) & (V38 != V39)))) => ((Y34 = Y35)))) & named(Z40) & p_s(Z40, X26) & p_s(Z40, Y27)) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
