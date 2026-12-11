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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (($true & (![Y2 : obj] : ~(p_s(X1, Y2) & p_r(i_a, Y2)))) | $false)))).
tff(ax_2, axiom, (![X3 : obj] : ~(($true & (![Y4 : obj] : ~(p_s(X3, Y4) & p_r(i_a, Y4)))) & $false))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) <=> p_r(Y6, X5)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_s(Y9, Y8) & ((?[V12 : dat, V13 : dat] : ($false & dt_integer(V12) & $false & dt_integer(V13) & (V12 != V13))) & (![V14 : dat, V15 : dat, V16 : dat] : (($false & dt_integer(V14) & $false & dt_integer(V15) & $false & dt_integer(V16)) => ((V14 = V15) | (V14 = V16) | (V15 = V16))))) & p_s(Y10, Y8) & ((?[V17 : dat, V18 : dat] : ($false & dt_integer(V17) & $false & dt_integer(V18) & (V17 != V18))) & (![V19 : dat, V20 : dat, V21 : dat] : (($false & dt_integer(V19) & $false & dt_integer(V20) & $false & dt_integer(V21)) => ((V19 = V20) | (V19 = V21) | (V20 = V21))))) & p_s(Y11, Y8) & ((?[V22 : dat, V23 : dat] : ($false & dt_integer(V22) & $false & dt_integer(V23) & (V22 != V23))) & (![V24 : dat, V25 : dat, V26 : dat] : (($false & dt_integer(V24) & $false & dt_integer(V25) & $false & dt_integer(V26)) => ((V24 = V25) | (V24 = V26) | (V25 = V26)))))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))))).
tff(ax_5, axiom, (![X27 : obj, X28 : obj, Y29 : obj] : ((p_s(Y29, X27) & p_s(Y29, X28)) => (X27 = X28)))).
tff(ax_6, axiom, (![X30 : obj, Y31 : obj, Z42 : obj, W43 : dat] : ((named(X30) & named(Y31) & ((?[Y32 : obj, Y33 : obj] : (p_r(X30, Y32) & $true & p_r(X30, Y33) & $true & (Y32 != Y33))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(X30, Y34) & $true & p_r(X30, Y35) & $true & p_r(X30, Y36) & $true) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) & ((?[Y37 : obj, Y38 : obj] : (p_r(Y31, Y37) & $true & p_r(Y31, Y38) & $true & (Y37 != Y38))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y31, Y39) & $true & p_r(Y31, Y40) & $true & p_r(Y31, Y41) & $true) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & named(Z42) & p_s(Z42, X30) & p_s(Z42, Y31) & dp_d(X30, W43) & dp_d(Y31, W43)) => (X30 = Y31)))).
tff(ax_7, axiom, $false).
