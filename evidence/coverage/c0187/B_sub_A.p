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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (((?[Y2 : obj] : (p_r(Y2, X1) & dp_d(Y2, lit_int_0))) & (![Y3 : obj, Y4 : obj] : ((p_r(Y3, X1) & dp_d(Y3, lit_int_0) & p_r(Y4, X1) & dp_d(Y4, lit_int_0)) => ((Y3 = Y4))))) | p_s(X1, i_b))))).
tff(ax_2, axiom, (![X5 : obj] : ~(((?[Y6 : obj] : (p_r(Y6, X5) & dp_d(Y6, lit_int_0))) & (![Y7 : obj, Y8 : obj] : ((p_r(Y7, X5) & dp_d(Y7, lit_int_0) & p_r(Y8, X5) & dp_d(Y8, lit_int_0)) => ((Y7 = Y8))))) & p_s(X5, i_b)))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : ($false => (![Y11 : obj] : ~(p_r(Y11, X9) & $true))))).
tff(ax_4, axiom, (![X12 : obj, V13 : dat] : ~(dp_d(X12, V13) & $false))).
tff(ax_5, axiom, (![V14 : dat] : (dt_def_dt(V14) <=> (((V14 = lit_int_1)) | dt_string(V14))))).
tff(ax_6, axiom, (![X15 : obj, Y16 : obj, Z47 : obj, W48 : dat] : ((named(X15) & named(Y16) & ((?[Y17 : obj, Y18 : obj] : (p_r(X15, Y17) & (?[V19 : dat, V20 : dat] : (dp_d(Y17, V19) & ((V19 = lit_int_1)) & dp_d(Y17, V20) & ((V20 = lit_int_1)) & (V19 != V20))) & p_r(X15, Y18) & (?[V21 : dat, V22 : dat] : (dp_d(Y18, V21) & ((V21 = lit_int_1)) & dp_d(Y18, V22) & ((V22 = lit_int_1)) & (V21 != V22))) & (Y17 != Y18))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(X15, Y23) & (?[V26 : dat, V27 : dat] : (dp_d(Y23, V26) & ((V26 = lit_int_1)) & dp_d(Y23, V27) & ((V27 = lit_int_1)) & (V26 != V27))) & p_r(X15, Y24) & (?[V28 : dat, V29 : dat] : (dp_d(Y24, V28) & ((V28 = lit_int_1)) & dp_d(Y24, V29) & ((V29 = lit_int_1)) & (V28 != V29))) & p_r(X15, Y25) & (?[V30 : dat, V31 : dat] : (dp_d(Y25, V30) & ((V30 = lit_int_1)) & dp_d(Y25, V31) & ((V31 = lit_int_1)) & (V30 != V31)))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & ((?[Y32 : obj, Y33 : obj] : (p_r(Y16, Y32) & (?[V34 : dat, V35 : dat] : (dp_d(Y32, V34) & ((V34 = lit_int_1)) & dp_d(Y32, V35) & ((V35 = lit_int_1)) & (V34 != V35))) & p_r(Y16, Y33) & (?[V36 : dat, V37 : dat] : (dp_d(Y33, V36) & ((V36 = lit_int_1)) & dp_d(Y33, V37) & ((V37 = lit_int_1)) & (V36 != V37))) & (Y32 != Y33))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y16, Y38) & (?[V41 : dat, V42 : dat] : (dp_d(Y38, V41) & ((V41 = lit_int_1)) & dp_d(Y38, V42) & ((V42 = lit_int_1)) & (V41 != V42))) & p_r(Y16, Y39) & (?[V43 : dat, V44 : dat] : (dp_d(Y39, V43) & ((V43 = lit_int_1)) & dp_d(Y39, V44) & ((V44 = lit_int_1)) & (V43 != V44))) & p_r(Y16, Y40) & (?[V45 : dat, V46 : dat] : (dp_d(Y40, V45) & ((V45 = lit_int_1)) & dp_d(Y40, V46) & ((V46 = lit_int_1)) & (V45 != V46)))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & named(Z47) & p_s(Z47, X15) & p_s(Z47, Y16) & dp_d(X15, W48) & dp_d(Y16, W48)) => (X15 = Y16)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
