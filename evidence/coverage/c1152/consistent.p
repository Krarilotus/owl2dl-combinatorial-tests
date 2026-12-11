% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (?[V3 : dat] : ($false & (~(dt_integer(V3)))))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj, Z6 : obj] : (($false & $false) => $false))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj, Z33 : obj] : ((named(X7) & named(Y8) & (?[Y9 : obj, Y10 : obj] : (p_r(X7, Y9) & ((?[V11 : dat, V12 : dat] : (dp_d(Y9, V11) & dt_integer(V11) & dp_d(Y9, V12) & dt_integer(V12) & (V11 != V12))) & (![V13 : dat, V14 : dat, V15 : dat] : ((dp_d(Y9, V13) & dt_integer(V13) & dp_d(Y9, V14) & dt_integer(V14) & dp_d(Y9, V15) & dt_integer(V15)) => ((V13 = V14) | (V13 = V15) | (V14 = V15))))) & p_r(X7, Y10) & ((?[V16 : dat, V17 : dat] : (dp_d(Y10, V16) & dt_integer(V16) & dp_d(Y10, V17) & dt_integer(V17) & (V16 != V17))) & (![V18 : dat, V19 : dat, V20 : dat] : ((dp_d(Y10, V18) & dt_integer(V18) & dp_d(Y10, V19) & dt_integer(V19) & dp_d(Y10, V20) & dt_integer(V20)) => ((V18 = V19) | (V18 = V20) | (V19 = V20))))) & (Y9 != Y10))) & (?[Y21 : obj, Y22 : obj] : (p_r(Y8, Y21) & ((?[V23 : dat, V24 : dat] : (dp_d(Y21, V23) & dt_integer(V23) & dp_d(Y21, V24) & dt_integer(V24) & (V23 != V24))) & (![V25 : dat, V26 : dat, V27 : dat] : ((dp_d(Y21, V25) & dt_integer(V25) & dp_d(Y21, V26) & dt_integer(V26) & dp_d(Y21, V27) & dt_integer(V27)) => ((V25 = V26) | (V25 = V27) | (V26 = V27))))) & p_r(Y8, Y22) & ((?[V28 : dat, V29 : dat] : (dp_d(Y22, V28) & dt_integer(V28) & dp_d(Y22, V29) & dt_integer(V29) & (V28 != V29))) & (![V30 : dat, V31 : dat, V32 : dat] : ((dp_d(Y22, V30) & dt_integer(V30) & dp_d(Y22, V31) & dt_integer(V31) & dp_d(Y22, V32) & dt_integer(V32)) => ((V30 = V31) | (V30 = V32) | (V31 = V32))))) & (Y21 != Y22))) & named(Z33) & p_s(X7, Z33) & p_s(Y8, Z33)) => (X7 = Y8)))).
tff(ax_4, axiom, $false).
