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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => ~(p_r(Y2, X1))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z5 : obj] : ((p_s(Y4, X3) & p_s(Z5, Y4)) => p_s(Z5, X3)))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : (dp_d(X6, V7) => (((V7 = lit_int_0)) | $true)))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z28 : obj, W29 : dat] : ((named(X8) & named(Y9) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(Y10, X8) & (?[V13 : dat, V14 : dat] : (dp_d(Y10, V13) & ((V13 = lit_int_0)) & dp_d(Y10, V14) & ((V14 = lit_int_0)) & (V13 != V14))) & p_r(Y11, X8) & (?[V15 : dat, V16 : dat] : (dp_d(Y11, V15) & ((V15 = lit_int_0)) & dp_d(Y11, V16) & ((V16 = lit_int_0)) & (V15 != V16))) & p_r(Y12, X8) & (?[V17 : dat, V18 : dat] : (dp_d(Y12, V17) & ((V17 = lit_int_0)) & dp_d(Y12, V18) & ((V18 = lit_int_0)) & (V17 != V18)))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_r(Y19, Y9) & (?[V22 : dat, V23 : dat] : (dp_d(Y19, V22) & ((V22 = lit_int_0)) & dp_d(Y19, V23) & ((V23 = lit_int_0)) & (V22 != V23))) & p_r(Y20, Y9) & (?[V24 : dat, V25 : dat] : (dp_d(Y20, V24) & ((V24 = lit_int_0)) & dp_d(Y20, V25) & ((V25 = lit_int_0)) & (V24 != V25))) & p_r(Y21, Y9) & (?[V26 : dat, V27 : dat] : (dp_d(Y21, V26) & ((V26 = lit_int_0)) & dp_d(Y21, V27) & ((V27 = lit_int_0)) & (V26 != V27)))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))) & named(Z28) & p_r(Z28, X8) & p_r(Z28, Y9) & dp_d(X8, W29) & dp_d(Y9, W29)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X30 : obj, Y31 : obj, Z50 : obj] : ((named(X30) & named(Y31) & ((?[Y32 : obj] : (p_r(Y32, X30) & (![V33 : dat, V34 : dat] : (($false & ((V33 = lit_int_0)) & $false & ((V34 = lit_int_0))) => ((V33 = V34)))))) & (![Y35 : obj, Y36 : obj] : ((p_r(Y35, X30) & (![V37 : dat, V38 : dat] : (($false & ((V37 = lit_int_0)) & $false & ((V38 = lit_int_0))) => ((V37 = V38)))) & p_r(Y36, X30) & (![V39 : dat, V40 : dat] : (($false & ((V39 = lit_int_0)) & $false & ((V40 = lit_int_0))) => ((V39 = V40))))) => ((Y35 = Y36))))) & ((?[Y41 : obj] : (p_r(Y41, Y31) & (![V42 : dat, V43 : dat] : (($false & ((V42 = lit_int_0)) & $false & ((V43 = lit_int_0))) => ((V42 = V43)))))) & (![Y44 : obj, Y45 : obj] : ((p_r(Y44, Y31) & (![V46 : dat, V47 : dat] : (($false & ((V46 = lit_int_0)) & $false & ((V47 = lit_int_0))) => ((V46 = V47)))) & p_r(Y45, Y31) & (![V48 : dat, V49 : dat] : (($false & ((V48 = lit_int_0)) & $false & ((V49 = lit_int_0))) => ((V48 = V49))))) => ((Y44 = Y45))))) & named(Z50) & $true & $true) => (X30 = Y31)))).
tff(ax_6, axiom, (![Y51 : obj] : ($false => ((?[Y52 : obj] : (p_r(Y52, Y51) & c_A(Y52))) & (![Y53 : obj, Y54 : obj] : ((p_r(Y53, Y51) & c_A(Y53) & p_r(Y54, Y51) & c_A(Y54)) => ((Y53 = Y54)))))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
