% Question: A_sub_B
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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X1, X2) & p_r(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ~(p_r(Y5, X4) & p_s(Y5, X4)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : ($false => ((?[Y8 : obj, Y9 : obj] : (p_s(X6, Y8) & (?[Y10 : obj] : ($false & p_r(Y10, Y10))) & p_s(X6, Y9) & (?[Y11 : obj] : ($false & p_r(Y11, Y11))) & (Y8 != Y9))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(X6, Y12) & (?[Y15 : obj] : ($false & p_r(Y15, Y15))) & p_s(X6, Y13) & (?[Y16 : obj] : ($false & p_r(Y16, Y16))) & p_s(X6, Y14) & (?[Y17 : obj] : ($false & p_r(Y17, Y17)))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))))))).
tff(ax_4, axiom, (![X18 : obj, Y19 : obj] : (p_s(Y19, X18) => (![Y20 : obj, Y21 : obj] : ((p_r(X18, Y20) & (![Y22 : obj] : (p_r(Y20, Y22) => $false)) & p_r(X18, Y21) & (![Y23 : obj] : (p_r(Y21, Y23) => $false))) => ((Y20 = Y21))))))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj] : (p_r(X24, Y25) => ~(p_r(Y25, X24))))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z52 : obj] : ((named(X26) & named(Y27) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(X26, Y28) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y28, Y31) & c_B(Y31) & p_r(Y28, Y32) & c_B(Y32) & p_r(Y28, Y33) & c_B(Y33)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))) & p_r(X26, Y29) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y29, Y34) & c_B(Y34) & p_r(Y29, Y35) & c_B(Y35) & p_r(Y29, Y36) & c_B(Y36)) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))) & p_r(X26, Y30) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_r(Y30, Y37) & c_B(Y37) & p_r(Y30, Y38) & c_B(Y38) & p_r(Y30, Y39) & c_B(Y39)) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39))))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y27, Y40) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y40, Y43) & c_B(Y43) & p_r(Y40, Y44) & c_B(Y44) & p_r(Y40, Y45) & c_B(Y45)) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))) & p_r(Y27, Y41) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_r(Y41, Y46) & c_B(Y46) & p_r(Y41, Y47) & c_B(Y47) & p_r(Y41, Y48) & c_B(Y48)) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48)))) & p_r(Y27, Y42) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_r(Y42, Y49) & c_B(Y49) & p_r(Y42, Y50) & c_B(Y50) & p_r(Y42, Y51) & c_B(Y51)) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51))))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42)))) & named(Z52) & p_r(X26, Z52) & p_r(Y27, Z52)) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
