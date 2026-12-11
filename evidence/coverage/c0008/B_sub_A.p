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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (p_r(X1, i_a) | (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_s(Y2, X1) & p_r(i_b, Y2) & p_s(Y3, X1) & p_r(i_b, Y3) & p_s(Y4, X1) & p_r(i_b, Y4)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))))))).
tff(ax_2, axiom, (![X5 : obj] : ~(p_r(X5, i_a) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y6, X5) & p_r(i_b, Y6) & p_s(Y7, X5) & p_r(i_b, Y7) & p_s(Y8, X5) & p_r(i_b, Y8)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_r(X9, Y10) => ((?[Y11 : obj] : (p_s(Y11, X9) & ((?[V12 : dat, V13 : dat] : ($false & dt_string(V12) & $false & dt_string(V13) & (V12 != V13))) & (![V14 : dat, V15 : dat, V16 : dat] : (($false & dt_string(V14) & $false & dt_string(V15) & $false & dt_string(V16)) => ((V14 = V15) | (V14 = V16) | (V15 = V16))))))) & (![Y17 : obj, Y18 : obj] : ((p_s(Y17, X9) & ((?[V19 : dat, V20 : dat] : ($false & dt_string(V19) & $false & dt_string(V20) & (V19 != V20))) & (![V21 : dat, V22 : dat, V23 : dat] : (($false & dt_string(V21) & $false & dt_string(V22) & $false & dt_string(V23)) => ((V21 = V22) | (V21 = V23) | (V22 = V23))))) & p_s(Y18, X9) & ((?[V24 : dat, V25 : dat] : ($false & dt_string(V24) & $false & dt_string(V25) & (V24 != V25))) & (![V26 : dat, V27 : dat, V28 : dat] : (($false & dt_string(V26) & $false & dt_string(V27) & $false & dt_string(V28)) => ((V26 = V27) | (V26 = V28) | (V27 = V28)))))) => ((Y17 = Y18)))))))).
tff(ax_4, axiom, (![X29 : obj, Y30 : obj] : (p_s(X29, Y30) => $true))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj] : (p_s(Y32, X31) => (c_B(X31) | p_r(X31, i_b))))).
tff(ax_6, axiom, (![X33 : obj, Y34 : obj, Z55 : obj] : ((named(X33) & named(Y34) & ((?[Y35 : obj, Y36 : obj] : (p_s(Y35, X33) & (?[V37 : dat] : ($false & dt_string(V37))) & p_s(Y36, X33) & (?[V38 : dat] : ($false & dt_string(V38))) & (Y35 != Y36))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(Y39, X33) & (?[V42 : dat] : ($false & dt_string(V42))) & p_s(Y40, X33) & (?[V43 : dat] : ($false & dt_string(V43))) & p_s(Y41, X33) & (?[V44 : dat] : ($false & dt_string(V44)))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & ((?[Y45 : obj, Y46 : obj] : (p_s(Y45, Y34) & (?[V47 : dat] : ($false & dt_string(V47))) & p_s(Y46, Y34) & (?[V48 : dat] : ($false & dt_string(V48))) & (Y45 != Y46))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_s(Y49, Y34) & (?[V52 : dat] : ($false & dt_string(V52))) & p_s(Y50, Y34) & (?[V53 : dat] : ($false & dt_string(V53))) & p_s(Y51, Y34) & (?[V54 : dat] : ($false & dt_string(V54)))) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51))))) & named(Z55) & p_s(X33, Z55) & p_s(Y34, Z55)) => (X33 = Y34)))).
tff(ax_7, axiom, ~(dp_d(i_a, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
