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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Z3 : obj] : (($false & $false) => $false))).
tff(ax_2, axiom, (![V4 : dat] : (dt_def_dt(V4) <=> (~(dt_string(V4)))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z19 : obj, W20 : dat] : ((named(X5) & named(Y6) & (?[Y7 : obj, Y8 : obj] : (p_s(Y7, X5) & (?[Y9 : obj, Y10 : obj] : (p_s(Y7, Y9) & ((Y9 = i_b)) & p_s(Y7, Y10) & ((Y10 = i_b)) & (Y9 != Y10))) & p_s(Y8, X5) & (?[Y11 : obj, Y12 : obj] : (p_s(Y8, Y11) & ((Y11 = i_b)) & p_s(Y8, Y12) & ((Y12 = i_b)) & (Y11 != Y12))) & (Y7 != Y8))) & (?[Y13 : obj, Y14 : obj] : (p_s(Y13, Y6) & (?[Y15 : obj, Y16 : obj] : (p_s(Y13, Y15) & ((Y15 = i_b)) & p_s(Y13, Y16) & ((Y16 = i_b)) & (Y15 != Y16))) & p_s(Y14, Y6) & (?[Y17 : obj, Y18 : obj] : (p_s(Y14, Y17) & ((Y17 = i_b)) & p_s(Y14, Y18) & ((Y18 = i_b)) & (Y17 != Y18))) & (Y13 != Y14))) & named(Z19) & p_s(Z19, X5) & p_s(Z19, Y6) & dp_d(X5, W20) & dp_d(Y6, W20)) => (X5 = Y6)))).
tff(ax_4, axiom, (![X21 : obj, Y22 : obj, Z31 : obj] : ((named(X21) & named(Y22) & (?[Y23 : obj, Y24 : obj] : (p_r(X21, Y23) & (?[V25 : dat] : (dp_d(Y23, V25) & (dt_integer(V25) & dt_int_le0(V25)))) & p_r(X21, Y24) & (?[V26 : dat] : (dp_d(Y24, V26) & (dt_integer(V26) & dt_int_le0(V26)))) & (Y23 != Y24))) & (?[Y27 : obj, Y28 : obj] : (p_r(Y22, Y27) & (?[V29 : dat] : (dp_d(Y27, V29) & (dt_integer(V29) & dt_int_le0(V29)))) & p_r(Y22, Y28) & (?[V30 : dat] : (dp_d(Y28, V30) & (dt_integer(V30) & dt_int_le0(V30)))) & (Y27 != Y28))) & named(Z31) & p_r(X21, Z31) & p_r(Y22, Z31)) => (X21 = Y22)))).
tff(ax_5, axiom, (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y32, i_a) & (![V35 : dat, V36 : dat, V37 : dat] : (($false & dt_def_dt(V35) & $false & dt_def_dt(V36) & $false & dt_def_dt(V37)) => ((V35 = V36) | (V35 = V37) | (V36 = V37)))) & p_s(Y33, i_a) & (![V38 : dat, V39 : dat, V40 : dat] : (($false & dt_def_dt(V38) & $false & dt_def_dt(V39) & $false & dt_def_dt(V40)) => ((V38 = V39) | (V38 = V40) | (V39 = V40)))) & p_s(Y34, i_a) & (![V41 : dat, V42 : dat, V43 : dat] : (($false & dt_def_dt(V41) & $false & dt_def_dt(V42) & $false & dt_def_dt(V43)) => ((V41 = V42) | (V41 = V43) | (V42 = V43))))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
