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
tff(ax_1, axiom, (![X1 : obj] : ((![V2 : dat] : (dp_d(X1, V2) => $true)) <=> ((X1 = i_b))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_r(Y5, Y4) & (![V8 : dat, V9 : dat, V10 : dat] : (($false & dt_string(V8) & $false & dt_string(V9) & $false & dt_string(V10)) => ((V8 = V9) | (V8 = V10) | (V9 = V10)))) & p_r(Y6, Y4) & (![V11 : dat, V12 : dat, V13 : dat] : (($false & dt_string(V11) & $false & dt_string(V12) & $false & dt_string(V13)) => ((V11 = V12) | (V11 = V13) | (V12 = V13)))) & p_r(Y7, Y4) & (![V14 : dat, V15 : dat, V16 : dat] : (($false & dt_string(V14) & $false & dt_string(V15) & $false & dt_string(V16)) => ((V14 = V15) | (V14 = V16) | (V15 = V16))))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
tff(ax_3, axiom, (![X17 : obj, Y18 : obj] : (p_r(X17, Y18) => p_r(Y18, X17)))).
tff(ax_4, axiom, (![X19 : obj, Y20 : obj, Z21 : obj] : (($true & $true) => $true))).
tff(ax_5, axiom, (![X22 : obj, V23 : dat] : ($false => (![Y24 : obj] : ~(p_s(Y24, X22) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y24) & p_r(i_b, Y25) & p_r(Y26, Y24) & p_r(i_b, Y26) & p_r(Y27, Y24) & p_r(i_b, Y27)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))))))).
tff(ax_6, axiom, (![X28 : obj, Y29 : obj, Z48 : obj, W49 : dat] : ((named(X28) & named(Y29) & ((?[Y30 : obj] : (p_s(Y30, X28) & (![Y31 : obj, Y32 : obj] : ((p_r(Y30, Y31) & ((Y31 = i_a)) & p_r(Y30, Y32) & ((Y32 = i_a))) => ((Y31 = Y32)))))) & (![Y33 : obj, Y34 : obj] : ((p_s(Y33, X28) & (![Y35 : obj, Y36 : obj] : ((p_r(Y33, Y35) & ((Y35 = i_a)) & p_r(Y33, Y36) & ((Y36 = i_a))) => ((Y35 = Y36)))) & p_s(Y34, X28) & (![Y37 : obj, Y38 : obj] : ((p_r(Y34, Y37) & ((Y37 = i_a)) & p_r(Y34, Y38) & ((Y38 = i_a))) => ((Y37 = Y38))))) => ((Y33 = Y34))))) & ((?[Y39 : obj] : (p_s(Y39, Y29) & (![Y40 : obj, Y41 : obj] : ((p_r(Y39, Y40) & ((Y40 = i_a)) & p_r(Y39, Y41) & ((Y41 = i_a))) => ((Y40 = Y41)))))) & (![Y42 : obj, Y43 : obj] : ((p_s(Y42, Y29) & (![Y44 : obj, Y45 : obj] : ((p_r(Y42, Y44) & ((Y44 = i_a)) & p_r(Y42, Y45) & ((Y45 = i_a))) => ((Y44 = Y45)))) & p_s(Y43, Y29) & (![Y46 : obj, Y47 : obj] : ((p_r(Y43, Y46) & ((Y46 = i_a)) & p_r(Y43, Y47) & ((Y47 = i_a))) => ((Y46 = Y47))))) => ((Y42 = Y43))))) & named(Z48) & p_r(X28, Z48) & p_r(Y29, Z48) & dp_d(X28, W49) & dp_d(Y29, W49)) => (X28 = Y29)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
