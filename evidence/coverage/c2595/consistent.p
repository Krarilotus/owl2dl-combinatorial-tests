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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X1, X2) & $true) => p_s(X1, X3)))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($true <=> $false))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_r(X6, Y7) => (![Y8 : obj] : (p_s(Y8, Y7) => (~(p_s(Y8, i_b)))))))).
tff(ax_4, axiom, (![X9 : obj, V10 : dat] : (dp_d(X9, V10) => (c_B(X9) & p_s(i_b, X9))))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj, Z25 : obj, W26 : dat] : ((named(X11) & named(Y12) & (![Y13 : obj] : (p_s(Y13, X11) => ((?[V14 : dat, V15 : dat] : ($false & dt_string(V14) & $false & dt_string(V15) & (V14 != V15))) & (![V16 : dat, V17 : dat, V18 : dat] : (($false & dt_string(V16) & $false & dt_string(V17) & $false & dt_string(V18)) => ((V16 = V17) | (V16 = V18) | (V17 = V18))))))) & (![Y19 : obj] : (p_s(Y19, Y12) => ((?[V20 : dat, V21 : dat] : ($false & dt_string(V20) & $false & dt_string(V21) & (V20 != V21))) & (![V22 : dat, V23 : dat, V24 : dat] : (($false & dt_string(V22) & $false & dt_string(V23) & $false & dt_string(V24)) => ((V22 = V23) | (V22 = V24) | (V23 = V24))))))) & named(Z25) & p_r(X11, Z25) & p_r(Y12, Z25) & dp_d(X11, W26) & dp_d(Y12, W26)) => (X11 = Y12)))).
tff(ax_6, axiom, (![X27 : obj, Y28 : obj, Z35 : obj, W36 : dat] : ((named(X27) & named(Y28) & (![V29 : dat, V30 : dat, V31 : dat] : ((dp_d(X27, V29) & (~(dt_string(V29))) & dp_d(X27, V30) & (~(dt_string(V30))) & dp_d(X27, V31) & (~(dt_string(V31)))) => ((V29 = V30) | (V29 = V31) | (V30 = V31)))) & (![V32 : dat, V33 : dat, V34 : dat] : ((dp_d(Y28, V32) & (~(dt_string(V32))) & dp_d(Y28, V33) & (~(dt_string(V33))) & dp_d(Y28, V34) & (~(dt_string(V34)))) => ((V32 = V33) | (V32 = V34) | (V33 = V34)))) & named(Z35) & p_r(X27, Z35) & p_r(Y28, Z35) & dp_d(X27, W36) & dp_d(Y28, W36)) => (X27 = Y28)))).
