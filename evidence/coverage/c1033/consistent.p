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
tff(ax_1, axiom, (![X1 : obj] : (((?[Y2 : obj] : (p_r(X1, Y2) & p_s(i_b, Y2))) & (![Y3 : obj, Y4 : obj] : ((p_r(X1, Y3) & p_s(i_b, Y3) & p_r(X1, Y4) & p_s(i_b, Y4)) => ((Y3 = Y4))))) => ((X1 = i_b))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => (![Y7 : obj] : ~(p_r(Y6, Y7) & (![V8 : dat] : (dp_d(Y7, V8) => (dt_integer(V8) & dt_int_ge1(V8))))))))).
tff(ax_3, axiom, (![X9 : obj] : p_r(X9, X9))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z24 : obj] : ((named(X10) & named(Y11) & (?[Y12 : obj, Y13 : obj] : (p_s(Y12, X10) & (?[Y14 : obj, Y15 : obj] : (p_s(Y12, Y14) & c_A(Y14) & p_s(Y12, Y15) & c_A(Y15) & (Y14 != Y15))) & p_s(Y13, X10) & (?[Y16 : obj, Y17 : obj] : (p_s(Y13, Y16) & c_A(Y16) & p_s(Y13, Y17) & c_A(Y17) & (Y16 != Y17))) & (Y12 != Y13))) & (?[Y18 : obj, Y19 : obj] : (p_s(Y18, Y11) & (?[Y20 : obj, Y21 : obj] : (p_s(Y18, Y20) & c_A(Y20) & p_s(Y18, Y21) & c_A(Y21) & (Y20 != Y21))) & p_s(Y19, Y11) & (?[Y22 : obj, Y23 : obj] : (p_s(Y19, Y22) & c_A(Y22) & p_s(Y19, Y23) & c_A(Y23) & (Y22 != Y23))) & (Y18 != Y19))) & named(Z24) & p_r(X10, Z24) & p_r(Y11, Z24)) => (X10 = Y11)))).
tff(ax_5, axiom, (![X25 : obj, Y26 : obj, Z33 : obj] : ((named(X25) & named(Y26) & (![Y27 : obj] : (p_s(X25, Y27) => (![Y28 : obj, Y29 : obj] : ((p_s(Y27, Y28) & $false & p_s(Y27, Y29) & $false) => ((Y28 = Y29)))))) & (![Y30 : obj] : (p_s(Y26, Y30) => (![Y31 : obj, Y32 : obj] : ((p_s(Y30, Y31) & $false & p_s(Y30, Y32) & $false) => ((Y31 = Y32)))))) & named(Z33) & p_s(Z33, X25) & p_s(Z33, Y26)) => (X25 = Y26)))).
tff(ax_6, axiom, ~($true)).
