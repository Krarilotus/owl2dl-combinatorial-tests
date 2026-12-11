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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X2, X1) & p_r(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj] : ~(p_s(X4, X4)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => ~(p_s(Y6, X5))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z21 : obj] : ((named(X7) & named(Y8) & (![Y9 : obj, Y10 : obj] : ((p_s(Y9, X7) & (?[Y11 : obj, Y12 : obj] : (p_s(Y9, Y11) & p_s(Y11, i_a) & p_s(Y9, Y12) & p_s(Y12, i_a) & (Y11 != Y12))) & p_s(Y10, X7) & (?[Y13 : obj, Y14 : obj] : (p_s(Y10, Y13) & p_s(Y13, i_a) & p_s(Y10, Y14) & p_s(Y14, i_a) & (Y13 != Y14)))) => ((Y9 = Y10)))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, Y8) & (?[Y17 : obj, Y18 : obj] : (p_s(Y15, Y17) & p_s(Y17, i_a) & p_s(Y15, Y18) & p_s(Y18, i_a) & (Y17 != Y18))) & p_s(Y16, Y8) & (?[Y19 : obj, Y20 : obj] : (p_s(Y16, Y19) & p_s(Y19, i_a) & p_s(Y16, Y20) & p_s(Y20, i_a) & (Y19 != Y20)))) => ((Y15 = Y16)))) & named(Z21) & p_s(X7, Z21) & p_s(Y8, Z21)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj, W42 : dat] : ((named(X22) & named(Y23) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, X22) & (?[V27 : dat, V28 : dat] : (dp_d(Y24, V27) & (dt_integer(V27) & dt_int_le0(V27)) & dp_d(Y24, V28) & (dt_integer(V28) & dt_int_le0(V28)) & (V27 != V28))) & p_s(Y25, X22) & (?[V29 : dat, V30 : dat] : (dp_d(Y25, V29) & (dt_integer(V29) & dt_int_le0(V29)) & dp_d(Y25, V30) & (dt_integer(V30) & dt_int_le0(V30)) & (V29 != V30))) & p_s(Y26, X22) & (?[V31 : dat, V32 : dat] : (dp_d(Y26, V31) & (dt_integer(V31) & dt_int_le0(V31)) & dp_d(Y26, V32) & (dt_integer(V32) & dt_int_le0(V32)) & (V31 != V32)))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y33, Y23) & (?[V36 : dat, V37 : dat] : (dp_d(Y33, V36) & (dt_integer(V36) & dt_int_le0(V36)) & dp_d(Y33, V37) & (dt_integer(V37) & dt_int_le0(V37)) & (V36 != V37))) & p_s(Y34, Y23) & (?[V38 : dat, V39 : dat] : (dp_d(Y34, V38) & (dt_integer(V38) & dt_int_le0(V38)) & dp_d(Y34, V39) & (dt_integer(V39) & dt_int_le0(V39)) & (V38 != V39))) & p_s(Y35, Y23) & (?[V40 : dat, V41 : dat] : (dp_d(Y35, V40) & (dt_integer(V40) & dt_int_le0(V40)) & dp_d(Y35, V41) & (dt_integer(V41) & dt_int_le0(V41)) & (V40 != V41)))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))) & dp_d(X22, W42) & dp_d(Y23, W42)) => (X22 = Y23)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
