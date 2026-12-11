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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => (![Y3 : obj, Y4 : obj] : ((p_s(X1, Y3) & (?[Y5 : obj] : (p_r(Y5, Y3) & p_r(Y5, Y5))) & p_s(X1, Y4) & (?[Y6 : obj] : (p_r(Y6, Y4) & p_r(Y6, Y6)))) => ((Y3 = Y4))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => ((?[Y9 : obj] : (p_s(Y9, Y8) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(Y9, Y10) & ((Y10 = i_a)) & p_r(Y9, Y11) & ((Y11 = i_a)) & p_r(Y9, Y12) & ((Y12 = i_a))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y13, Y8) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y13, Y15) & ((Y15 = i_a)) & p_r(Y13, Y16) & ((Y16 = i_a)) & p_r(Y13, Y17) & ((Y17 = i_a))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & p_s(Y14, Y8) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y14, Y18) & ((Y18 = i_a)) & p_r(Y14, Y19) & ((Y19 = i_a)) & p_r(Y14, Y20) & ((Y20 = i_a))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) => ((Y13 = Y14)))))))).
tff(ax_3, axiom, (![X21 : obj, X22 : obj, Y23 : obj] : ((p_s(X21, Y23) & p_s(X22, Y23)) => (X21 = X22)))).
tff(ax_4, axiom, (![X24 : obj] : p_r(X24, X24))).
tff(ax_5, axiom, (![X25 : obj, Y26 : obj] : (p_r(Y26, X25) => ~(p_r(X25, Y26))))).
tff(ax_6, axiom, (![X27 : obj, Y28 : obj, Z49 : obj] : ((named(X27) & named(Y28) & ((?[Y29 : obj, Y30 : obj] : (p_r(X27, Y29) & (![V31 : dat] : ($false => dt_string(V31))) & p_r(X27, Y30) & (![V32 : dat] : ($false => dt_string(V32))) & (Y29 != Y30))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(X27, Y33) & (![V36 : dat] : ($false => dt_string(V36))) & p_r(X27, Y34) & (![V37 : dat] : ($false => dt_string(V37))) & p_r(X27, Y35) & (![V38 : dat] : ($false => dt_string(V38)))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & ((?[Y39 : obj, Y40 : obj] : (p_r(Y28, Y39) & (![V41 : dat] : ($false => dt_string(V41))) & p_r(Y28, Y40) & (![V42 : dat] : ($false => dt_string(V42))) & (Y39 != Y40))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y28, Y43) & (![V46 : dat] : ($false => dt_string(V46))) & p_r(Y28, Y44) & (![V47 : dat] : ($false => dt_string(V47))) & p_r(Y28, Y45) & (![V48 : dat] : ($false => dt_string(V48)))) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45))))) & named(Z49) & p_s(X27, Z49) & p_s(Y28, Z49)) => (X27 = Y28)))).
