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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : (($true & $true) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) <=> p_s(Y5, X4)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_r(X6, Y7) => (![Y8 : obj] : ($false => (![Y9 : obj] : ($false => p_s(Y9, Y9)))))))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj] : (p_s(X10, Y11) => ((?[Y12 : obj] : (p_s(X10, Y12) & ((?[V13 : dat] : ($false & dt_string(V13))) & (![V14 : dat, V15 : dat] : (($false & dt_string(V14) & $false & dt_string(V15)) => ((V14 = V15))))))) & (![Y16 : obj, Y17 : obj] : ((p_s(X10, Y16) & ((?[V18 : dat] : ($false & dt_string(V18))) & (![V19 : dat, V20 : dat] : (($false & dt_string(V19) & $false & dt_string(V20)) => ((V19 = V20))))) & p_s(X10, Y17) & ((?[V21 : dat] : ($false & dt_string(V21))) & (![V22 : dat, V23 : dat] : (($false & dt_string(V22) & $false & dt_string(V23)) => ((V22 = V23)))))) => ((Y16 = Y17)))))))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj, W42 : dat] : ((named(X24) & named(Y25) & (?[Y26 : obj, Y27 : obj] : (p_s(Y26, X24) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y26) & $true & p_s(Y29, Y26) & $true & p_s(Y30, Y26) & $true) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & p_s(Y27, X24) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y31, Y27) & $true & p_s(Y32, Y27) & $true & p_s(Y33, Y27) & $true) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))) & (Y26 != Y27))) & (?[Y34 : obj, Y35 : obj] : (p_s(Y34, Y25) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y36, Y34) & $true & p_s(Y37, Y34) & $true & p_s(Y38, Y34) & $true) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & p_s(Y35, Y25) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(Y39, Y35) & $true & p_s(Y40, Y35) & $true & p_s(Y41, Y35) & $true) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))) & (Y34 != Y35))) & dp_d(X24, W42) & dp_d(Y25, W42)) => (X24 = Y25)))).
tff(ax_6, axiom, (![X43 : obj, Y44 : obj, Z45 : obj, W46 : dat] : ((named(X43) & named(Y44) & (c_B(X43) & p_s(X43, X43)) & (c_B(Y44) & p_s(Y44, Y44)) & named(Z45) & p_r(Z45, X43) & p_r(Z45, Y44) & dp_d(X43, W46) & dp_d(Y44, W46)) => (X43 = Y44)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
