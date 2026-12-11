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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (?[Y3 : obj] : (p_s(Y2, Y3) & ((?[Y4 : obj, Y5 : obj] : (p_s(Y4, Y3) & p_s(Y4, i_b) & p_s(Y5, Y3) & p_s(Y5, i_b) & (Y4 != Y5))) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y6, Y3) & p_s(Y6, i_b) & p_s(Y7, Y3) & p_s(Y7, i_b) & p_s(Y8, Y3) & p_s(Y8, i_b)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))))))))).
tff(ax_2, axiom, (![X9 : obj, X10 : obj, Y11 : obj] : ((p_r(X9, Y11) & p_r(X10, Y11)) => (X9 = X10)))).
tff(ax_3, axiom, (![X12 : obj, V13 : dat] : ($false => ((?[Y14 : obj, Y15 : obj] : (p_r(X12, Y14) & $true & p_r(X12, Y15) & $true & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(X12, Y16) & $true & p_r(X12, Y17) & $true & p_r(X12, Y18) & $true) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))))))).
tff(ax_4, axiom, (![V19 : dat] : (dt_def_dt(V19) <=> ((dt_integer(V19) & dt_int_le0(V19)) & $true)))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, W34 : dat] : ((named(X20) & named(Y21) & ((?[Y22 : obj] : (p_s(X20, Y22) & (![Y23 : obj] : ~(p_r(Y22, Y23) & $true)))) & (![Y24 : obj, Y25 : obj] : ((p_s(X20, Y24) & (![Y26 : obj] : ~(p_r(Y24, Y26) & $true)) & p_s(X20, Y25) & (![Y27 : obj] : ~(p_r(Y25, Y27) & $true))) => ((Y24 = Y25))))) & ((?[Y28 : obj] : (p_s(Y21, Y28) & (![Y29 : obj] : ~(p_r(Y28, Y29) & $true)))) & (![Y30 : obj, Y31 : obj] : ((p_s(Y21, Y30) & (![Y32 : obj] : ~(p_r(Y30, Y32) & $true)) & p_s(Y21, Y31) & (![Y33 : obj] : ~(p_r(Y31, Y33) & $true))) => ((Y30 = Y31))))) & dp_d(X20, W34) & dp_d(Y21, W34)) => (X20 = Y21)))).
tff(ax_6, axiom, p_r(i_b, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
