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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (((?[Y2 : obj] : (p_r(Y2, X1) & p_r(Y2, Y2))) & (![Y3 : obj, Y4 : obj] : ((p_r(Y3, X1) & p_r(Y3, Y3) & p_r(Y4, X1) & p_r(Y4, Y4)) => ((Y3 = Y4))))) | ((X1 = i_a)))))).
tff(ax_2, axiom, (![X5 : obj] : ~(((?[Y6 : obj] : (p_r(Y6, X5) & p_r(Y6, Y6))) & (![Y7 : obj, Y8 : obj] : ((p_r(Y7, X5) & p_r(Y7, Y7) & p_r(Y8, X5) & p_r(Y8, Y8)) => ((Y7 = Y8))))) & ((X5 = i_a))))).
tff(ax_3, axiom, (![X9 : obj] : (c_B(X9) <=> (((?[V10 : dat] : ($false & dt_string(V10))) & (![V11 : dat, V12 : dat] : (($false & dt_string(V11) & $false & dt_string(V12)) => ((V11 = V12))))) | ((X9 = i_b)))))).
tff(ax_4, axiom, (![X13 : obj] : ~(((?[V14 : dat] : ($false & dt_string(V14))) & (![V15 : dat, V16 : dat] : (($false & dt_string(V15) & $false & dt_string(V16)) => ((V15 = V16))))) & ((X13 = i_b))))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj] : (p_s(X17, Y18) => ~(p_s(Y18, X17))))).
tff(ax_6, axiom, (![X19 : obj, V20 : dat] : (dp_d(X19, V20) => $true))).
tff(ax_7, axiom, (![X21 : obj, V22 : dat] : ($false => ((?[Y23 : obj, Y24 : obj] : (p_r(Y23, X21) & (?[Y25 : obj] : ($true & $true)) & p_r(Y24, X21) & (?[Y26 : obj] : ($true & $true)) & (Y23 != Y24))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y27, X21) & (?[Y30 : obj] : ($true & $true)) & p_r(Y28, X21) & (?[Y31 : obj] : ($true & $true)) & p_r(Y29, X21) & (?[Y32 : obj] : ($true & $true))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))))))).
tff(ax_8, axiom, (![X33 : obj, Y34 : obj, Z47 : obj, W48 : dat] : ((named(X33) & named(Y34) & ((?[Y35 : obj] : (p_r(X33, Y35) & (![Y36 : obj] : ~(p_s(Y36, Y35) & p_r(Y36, i_b))))) & (![Y37 : obj, Y38 : obj] : ((p_r(X33, Y37) & (![Y39 : obj] : ~(p_s(Y39, Y37) & p_r(Y39, i_b))) & p_r(X33, Y38) & (![Y40 : obj] : ~(p_s(Y40, Y38) & p_r(Y40, i_b)))) => ((Y37 = Y38))))) & ((?[Y41 : obj] : (p_r(Y34, Y41) & (![Y42 : obj] : ~(p_s(Y42, Y41) & p_r(Y42, i_b))))) & (![Y43 : obj, Y44 : obj] : ((p_r(Y34, Y43) & (![Y45 : obj] : ~(p_s(Y45, Y43) & p_r(Y45, i_b))) & p_r(Y34, Y44) & (![Y46 : obj] : ~(p_s(Y46, Y44) & p_r(Y46, i_b)))) => ((Y43 = Y44))))) & named(Z47) & p_s(X33, Z47) & p_s(Y34, Z47) & dp_d(X33, W48) & dp_d(Y34, W48)) => (X33 = Y34)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
