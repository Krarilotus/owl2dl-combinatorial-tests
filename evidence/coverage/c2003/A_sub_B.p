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
tff(ax_1, axiom, (![X1 : obj] : ($false => (![Y2 : obj] : (p_s(X1, Y2) => dp_d(Y2, lit_int_1)))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => ($false | ((X3 = i_a) | (X3 = i_b)))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($true => (?[Y7 : obj] : (p_r(Y7, Y6) & (![Y8 : obj] : (p_r(Y8, Y7) => c_B(Y8)))))))).
tff(ax_4, axiom, (![X9 : obj, V10 : dat, V11 : dat] : ((dp_d(X9, V10) & dp_d(X9, V11)) => (V10 = V11)))).
tff(ax_5, axiom, (![V12 : dat] : (dt_def_dt(V12) <=> (((V12 = lit_int_1)) & (dt_integer(V12) & dt_int_ge1(V12)))))).
tff(ax_6, axiom, (![X13 : obj, Y14 : obj, W39 : dat] : ((named(X13) & named(Y14) & (?[Y15 : obj, Y16 : obj] : (p_r(X13, Y15) & ((?[V17 : dat, V18 : dat] : ($false & (dt_integer(V17) & dt_int_ge1(V17)) & $false & (dt_integer(V18) & dt_int_ge1(V18)) & (V17 != V18))) & (![V19 : dat, V20 : dat, V21 : dat] : (($false & (dt_integer(V19) & dt_int_ge1(V19)) & $false & (dt_integer(V20) & dt_int_ge1(V20)) & $false & (dt_integer(V21) & dt_int_ge1(V21))) => ((V19 = V20) | (V19 = V21) | (V20 = V21))))) & p_r(X13, Y16) & ((?[V22 : dat, V23 : dat] : ($false & (dt_integer(V22) & dt_int_ge1(V22)) & $false & (dt_integer(V23) & dt_int_ge1(V23)) & (V22 != V23))) & (![V24 : dat, V25 : dat, V26 : dat] : (($false & (dt_integer(V24) & dt_int_ge1(V24)) & $false & (dt_integer(V25) & dt_int_ge1(V25)) & $false & (dt_integer(V26) & dt_int_ge1(V26))) => ((V24 = V25) | (V24 = V26) | (V25 = V26))))) & (Y15 != Y16))) & (?[Y27 : obj, Y28 : obj] : (p_r(Y14, Y27) & ((?[V29 : dat, V30 : dat] : ($false & (dt_integer(V29) & dt_int_ge1(V29)) & $false & (dt_integer(V30) & dt_int_ge1(V30)) & (V29 != V30))) & (![V31 : dat, V32 : dat, V33 : dat] : (($false & (dt_integer(V31) & dt_int_ge1(V31)) & $false & (dt_integer(V32) & dt_int_ge1(V32)) & $false & (dt_integer(V33) & dt_int_ge1(V33))) => ((V31 = V32) | (V31 = V33) | (V32 = V33))))) & p_r(Y14, Y28) & ((?[V34 : dat, V35 : dat] : ($false & (dt_integer(V34) & dt_int_ge1(V34)) & $false & (dt_integer(V35) & dt_int_ge1(V35)) & (V34 != V35))) & (![V36 : dat, V37 : dat, V38 : dat] : (($false & (dt_integer(V36) & dt_int_ge1(V36)) & $false & (dt_integer(V37) & dt_int_ge1(V37)) & $false & (dt_integer(V38) & dt_int_ge1(V38))) => ((V36 = V37) | (V36 = V38) | (V37 = V38))))) & (Y27 != Y28))) & dp_d(X13, W39) & dp_d(Y14, W39)) => (X13 = Y14)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
