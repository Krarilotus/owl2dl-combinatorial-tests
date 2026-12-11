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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => ((?[Y3 : obj] : (p_s(Y3, X1) & (![V4 : dat, V5 : dat, V6 : dat] : (($false & $true & $false & $true & $false & $true) => ((V4 = V5) | (V4 = V6) | (V5 = V6)))))) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, X1) & (![V9 : dat, V10 : dat, V11 : dat] : (($false & $true & $false & $true & $false & $true) => ((V9 = V10) | (V9 = V11) | (V10 = V11)))) & p_s(Y8, X1) & (![V12 : dat, V13 : dat, V14 : dat] : (($false & $true & $false & $true & $false & $true) => ((V12 = V13) | (V12 = V14) | (V13 = V14))))) => ((Y7 = Y8)))))))).
tff(ax_2, axiom, (![X15 : obj] : p_r(X15, X15))).
tff(ax_3, axiom, (![X16 : obj, Y17 : obj] : ($false => $false))).
tff(ax_4, axiom, (![X18 : obj, V19 : dat] : ($false => $true))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z28 : obj, W29 : dat] : ((named(X20) & named(Y21) & (![Y22 : obj] : ($true => (![Y23 : obj, Y24 : obj] : ((p_r(Y22, Y23) & p_r(i_b, Y23) & p_r(Y22, Y24) & p_r(i_b, Y24)) => ((Y23 = Y24)))))) & (![Y25 : obj] : ($true => (![Y26 : obj, Y27 : obj] : ((p_r(Y25, Y26) & p_r(i_b, Y26) & p_r(Y25, Y27) & p_r(i_b, Y27)) => ((Y26 = Y27)))))) & named(Z28) & p_r(X20, Z28) & p_r(Y21, Z28) & dp_d(X20, W29) & dp_d(Y21, W29)) => (X20 = Y21)))).
tff(ax_6, axiom, (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(i_b, Y30) & ((?[Y33 : obj, Y34 : obj] : (p_s(Y30, Y33) & p_r(i_a, Y33) & p_s(Y30, Y34) & p_r(i_a, Y34) & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y30, Y35) & p_r(i_a, Y35) & p_s(Y30, Y36) & p_r(i_a, Y36) & p_s(Y30, Y37) & p_r(i_a, Y37)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & p_r(i_b, Y31) & ((?[Y38 : obj, Y39 : obj] : (p_s(Y31, Y38) & p_r(i_a, Y38) & p_s(Y31, Y39) & p_r(i_a, Y39) & (Y38 != Y39))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(Y31, Y40) & p_r(i_a, Y40) & p_s(Y31, Y41) & p_r(i_a, Y41) & p_s(Y31, Y42) & p_r(i_a, Y42)) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & p_r(i_b, Y32) & ((?[Y43 : obj, Y44 : obj] : (p_s(Y32, Y43) & p_r(i_a, Y43) & p_s(Y32, Y44) & p_r(i_a, Y44) & (Y43 != Y44))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_s(Y32, Y45) & p_r(i_a, Y45) & p_s(Y32, Y46) & p_r(i_a, Y46) & p_s(Y32, Y47) & p_r(i_a, Y47)) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47)))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
