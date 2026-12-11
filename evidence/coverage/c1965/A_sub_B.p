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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) <=> $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => p_s(X3, Y4)))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ~(dp_d(X5, V6) & $false))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z49 : obj] : ((named(X7) & named(Y8) & ((?[Y9 : obj, Y10 : obj] : (p_r(X7, Y9) & ((?[V11 : dat] : (dp_d(Y9, V11) & ((V11 = lit_int_0)))) & (![V12 : dat, V13 : dat] : ((dp_d(Y9, V12) & ((V12 = lit_int_0)) & dp_d(Y9, V13) & ((V13 = lit_int_0))) => ((V12 = V13))))) & p_r(X7, Y10) & ((?[V14 : dat] : (dp_d(Y10, V14) & ((V14 = lit_int_0)))) & (![V15 : dat, V16 : dat] : ((dp_d(Y10, V15) & ((V15 = lit_int_0)) & dp_d(Y10, V16) & ((V16 = lit_int_0))) => ((V15 = V16))))) & (Y9 != Y10))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(X7, Y17) & ((?[V20 : dat] : (dp_d(Y17, V20) & ((V20 = lit_int_0)))) & (![V21 : dat, V22 : dat] : ((dp_d(Y17, V21) & ((V21 = lit_int_0)) & dp_d(Y17, V22) & ((V22 = lit_int_0))) => ((V21 = V22))))) & p_r(X7, Y18) & ((?[V23 : dat] : (dp_d(Y18, V23) & ((V23 = lit_int_0)))) & (![V24 : dat, V25 : dat] : ((dp_d(Y18, V24) & ((V24 = lit_int_0)) & dp_d(Y18, V25) & ((V25 = lit_int_0))) => ((V24 = V25))))) & p_r(X7, Y19) & ((?[V26 : dat] : (dp_d(Y19, V26) & ((V26 = lit_int_0)))) & (![V27 : dat, V28 : dat] : ((dp_d(Y19, V27) & ((V27 = lit_int_0)) & dp_d(Y19, V28) & ((V28 = lit_int_0))) => ((V27 = V28)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y8, Y29) & ((?[V31 : dat] : (dp_d(Y29, V31) & ((V31 = lit_int_0)))) & (![V32 : dat, V33 : dat] : ((dp_d(Y29, V32) & ((V32 = lit_int_0)) & dp_d(Y29, V33) & ((V33 = lit_int_0))) => ((V32 = V33))))) & p_r(Y8, Y30) & ((?[V34 : dat] : (dp_d(Y30, V34) & ((V34 = lit_int_0)))) & (![V35 : dat, V36 : dat] : ((dp_d(Y30, V35) & ((V35 = lit_int_0)) & dp_d(Y30, V36) & ((V36 = lit_int_0))) => ((V35 = V36))))) & (Y29 != Y30))) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_r(Y8, Y37) & ((?[V40 : dat] : (dp_d(Y37, V40) & ((V40 = lit_int_0)))) & (![V41 : dat, V42 : dat] : ((dp_d(Y37, V41) & ((V41 = lit_int_0)) & dp_d(Y37, V42) & ((V42 = lit_int_0))) => ((V41 = V42))))) & p_r(Y8, Y38) & ((?[V43 : dat] : (dp_d(Y38, V43) & ((V43 = lit_int_0)))) & (![V44 : dat, V45 : dat] : ((dp_d(Y38, V44) & ((V44 = lit_int_0)) & dp_d(Y38, V45) & ((V45 = lit_int_0))) => ((V44 = V45))))) & p_r(Y8, Y39) & ((?[V46 : dat] : (dp_d(Y39, V46) & ((V46 = lit_int_0)))) & (![V47 : dat, V48 : dat] : ((dp_d(Y39, V47) & ((V47 = lit_int_0)) & dp_d(Y39, V48) & ((V48 = lit_int_0))) => ((V47 = V48)))))) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39))))) & named(Z49) & p_r(X7, Z49) & p_r(Y8, Z49)) => (X7 = Y8)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
