% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj] : ((![Y2 : obj] : ~(p_s(X1, Y2) & ((Y2 = i_b)))) => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => ((?[Y5 : obj] : (p_r(Y5, Y4) & ((?[Y6 : obj] : (p_r(Y5, Y6) & $false)) & (![Y7 : obj, Y8 : obj] : ((p_r(Y5, Y7) & $false & p_r(Y5, Y8) & $false) => ((Y7 = Y8))))))) & (![Y9 : obj, Y10 : obj] : ((p_r(Y9, Y4) & ((?[Y11 : obj] : (p_r(Y9, Y11) & $false)) & (![Y12 : obj, Y13 : obj] : ((p_r(Y9, Y12) & $false & p_r(Y9, Y13) & $false) => ((Y12 = Y13))))) & p_r(Y10, Y4) & ((?[Y14 : obj] : (p_r(Y10, Y14) & $false)) & (![Y15 : obj, Y16 : obj] : ((p_r(Y10, Y15) & $false & p_r(Y10, Y16) & $false) => ((Y15 = Y16)))))) => ((Y9 = Y10)))))))).
tff(ax_3, axiom, (![X17 : obj] : ~(p_r(X17, X17)))).
tff(ax_4, axiom, (![X18 : obj, Y19 : obj] : (p_r(X18, Y19) => ~(p_r(Y19, X18))))).
tff(ax_5, axiom, (![X20 : obj, V21 : dat] : ($false => ($true | dt_string(V21))))).
tff(ax_6, axiom, (![X22 : obj, Y23 : obj, Z48 : obj] : ((named(X22) & named(Y23) & ((?[Y24 : obj] : (p_s(Y24, X22) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y24, Y25) & c_A(Y25) & p_s(Y24, Y26) & c_A(Y26) & p_s(Y24, Y27) & c_A(Y27)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))) & (![Y28 : obj, Y29 : obj] : ((p_s(Y28, X22) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y28, Y30) & c_A(Y30) & p_s(Y28, Y31) & c_A(Y31) & p_s(Y28, Y32) & c_A(Y32)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & p_s(Y29, X22) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y29, Y33) & c_A(Y33) & p_s(Y29, Y34) & c_A(Y34) & p_s(Y29, Y35) & c_A(Y35)) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) => ((Y28 = Y29))))) & ((?[Y36 : obj] : (p_s(Y36, Y23) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_s(Y36, Y37) & c_A(Y37) & p_s(Y36, Y38) & c_A(Y38) & p_s(Y36, Y39) & c_A(Y39)) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39)))))) & (![Y40 : obj, Y41 : obj] : ((p_s(Y40, Y23) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_s(Y40, Y42) & c_A(Y42) & p_s(Y40, Y43) & c_A(Y43) & p_s(Y40, Y44) & c_A(Y44)) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44)))) & p_s(Y41, Y23) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_s(Y41, Y45) & c_A(Y45) & p_s(Y41, Y46) & c_A(Y46) & p_s(Y41, Y47) & c_A(Y47)) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47))))) => ((Y40 = Y41))))) & named(Z48) & p_s(X22, Z48) & p_s(Y23, Z48)) => (X22 = Y23)))).
