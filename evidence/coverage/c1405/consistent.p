% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => ((?[Y3 : obj] : (p_s(Y2, Y3) & (?[V4 : dat] : ($false & $true)))) & (![Y5 : obj, Y6 : obj] : ((p_s(Y2, Y5) & (?[V7 : dat] : ($false & $true)) & p_s(Y2, Y6) & (?[V8 : dat] : ($false & $true))) => ((Y5 = Y6)))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : ($false => (![Y11 : obj, Y12 : obj] : ((p_s(Y10, Y11) & ((?[V13 : dat, V14 : dat] : ($false & $true & $false & $true & (V13 != V14))) & (![V15 : dat, V16 : dat, V17 : dat] : (($false & $true & $false & $true & $false & $true) => ((V15 = V16) | (V15 = V17) | (V16 = V17))))) & p_s(Y10, Y12) & ((?[V18 : dat, V19 : dat] : ($false & $true & $false & $true & (V18 != V19))) & (![V20 : dat, V21 : dat, V22 : dat] : (($false & $true & $false & $true & $false & $true) => ((V20 = V21) | (V20 = V22) | (V21 = V22)))))) => ((Y11 = Y12))))))).
tff(ax_3, axiom, (![X23 : obj, Y24 : obj, Y25 : obj] : ((p_s(X23, Y24) & p_s(X23, Y25)) => (Y24 = Y25)))).
tff(ax_4, axiom, (![X26 : obj] : ~(p_s(X26, X26)))).
tff(ax_5, axiom, (![X27 : obj, V28 : dat] : (dp_d(X27, V28) => ((?[Y29 : obj, Y30 : obj] : (p_s(X27, Y29) & ((?[Y31 : obj] : (p_r(Y29, Y31) & p_s(Y31, Y31))) & (![Y32 : obj, Y33 : obj] : ((p_r(Y29, Y32) & p_s(Y32, Y32) & p_r(Y29, Y33) & p_s(Y33, Y33)) => ((Y32 = Y33))))) & p_s(X27, Y30) & ((?[Y34 : obj] : (p_r(Y30, Y34) & p_s(Y34, Y34))) & (![Y35 : obj, Y36 : obj] : ((p_r(Y30, Y35) & p_s(Y35, Y35) & p_r(Y30, Y36) & p_s(Y36, Y36)) => ((Y35 = Y36))))) & (Y29 != Y30))) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_s(X27, Y37) & ((?[Y40 : obj] : (p_r(Y37, Y40) & p_s(Y40, Y40))) & (![Y41 : obj, Y42 : obj] : ((p_r(Y37, Y41) & p_s(Y41, Y41) & p_r(Y37, Y42) & p_s(Y42, Y42)) => ((Y41 = Y42))))) & p_s(X27, Y38) & ((?[Y43 : obj] : (p_r(Y38, Y43) & p_s(Y43, Y43))) & (![Y44 : obj, Y45 : obj] : ((p_r(Y38, Y44) & p_s(Y44, Y44) & p_r(Y38, Y45) & p_s(Y45, Y45)) => ((Y44 = Y45))))) & p_s(X27, Y39) & ((?[Y46 : obj] : (p_r(Y39, Y46) & p_s(Y46, Y46))) & (![Y47 : obj, Y48 : obj] : ((p_r(Y39, Y47) & p_s(Y47, Y47) & p_r(Y39, Y48) & p_s(Y48, Y48)) => ((Y47 = Y48)))))) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39)))))))).
tff(ax_6, axiom, $false).
