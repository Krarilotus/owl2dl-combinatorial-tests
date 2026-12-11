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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Z39 : obj, W40 : dat] : ((named(X1) & named(Y2) & ((?[Y3 : obj] : (p_s(Y3, X1) & ((?[V4 : dat, V5 : dat] : (dp_d(Y3, V4) & dt_integer(V4) & dp_d(Y3, V5) & dt_integer(V5) & (V4 != V5))) & (![V6 : dat, V7 : dat, V8 : dat] : ((dp_d(Y3, V6) & dt_integer(V6) & dp_d(Y3, V7) & dt_integer(V7) & dp_d(Y3, V8) & dt_integer(V8)) => ((V6 = V7) | (V6 = V8) | (V7 = V8))))))) & (![Y9 : obj, Y10 : obj] : ((p_s(Y9, X1) & ((?[V11 : dat, V12 : dat] : (dp_d(Y9, V11) & dt_integer(V11) & dp_d(Y9, V12) & dt_integer(V12) & (V11 != V12))) & (![V13 : dat, V14 : dat, V15 : dat] : ((dp_d(Y9, V13) & dt_integer(V13) & dp_d(Y9, V14) & dt_integer(V14) & dp_d(Y9, V15) & dt_integer(V15)) => ((V13 = V14) | (V13 = V15) | (V14 = V15))))) & p_s(Y10, X1) & ((?[V16 : dat, V17 : dat] : (dp_d(Y10, V16) & dt_integer(V16) & dp_d(Y10, V17) & dt_integer(V17) & (V16 != V17))) & (![V18 : dat, V19 : dat, V20 : dat] : ((dp_d(Y10, V18) & dt_integer(V18) & dp_d(Y10, V19) & dt_integer(V19) & dp_d(Y10, V20) & dt_integer(V20)) => ((V18 = V19) | (V18 = V20) | (V19 = V20)))))) => ((Y9 = Y10))))) & ((?[Y21 : obj] : (p_s(Y21, Y2) & ((?[V22 : dat, V23 : dat] : (dp_d(Y21, V22) & dt_integer(V22) & dp_d(Y21, V23) & dt_integer(V23) & (V22 != V23))) & (![V24 : dat, V25 : dat, V26 : dat] : ((dp_d(Y21, V24) & dt_integer(V24) & dp_d(Y21, V25) & dt_integer(V25) & dp_d(Y21, V26) & dt_integer(V26)) => ((V24 = V25) | (V24 = V26) | (V25 = V26))))))) & (![Y27 : obj, Y28 : obj] : ((p_s(Y27, Y2) & ((?[V29 : dat, V30 : dat] : (dp_d(Y27, V29) & dt_integer(V29) & dp_d(Y27, V30) & dt_integer(V30) & (V29 != V30))) & (![V31 : dat, V32 : dat, V33 : dat] : ((dp_d(Y27, V31) & dt_integer(V31) & dp_d(Y27, V32) & dt_integer(V32) & dp_d(Y27, V33) & dt_integer(V33)) => ((V31 = V32) | (V31 = V33) | (V32 = V33))))) & p_s(Y28, Y2) & ((?[V34 : dat, V35 : dat] : (dp_d(Y28, V34) & dt_integer(V34) & dp_d(Y28, V35) & dt_integer(V35) & (V34 != V35))) & (![V36 : dat, V37 : dat, V38 : dat] : ((dp_d(Y28, V36) & dt_integer(V36) & dp_d(Y28, V37) & dt_integer(V37) & dp_d(Y28, V38) & dt_integer(V38)) => ((V36 = V37) | (V36 = V38) | (V37 = V38)))))) => ((Y27 = Y28))))) & named(Z39) & p_s(Z39, X1) & p_s(Z39, Y2) & dp_d(X1, W40) & dp_d(Y2, W40)) => (X1 = Y2)))).
tff(ax_2, axiom, ~(p_r(i_a, i_b))).
tff(ax_3, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
