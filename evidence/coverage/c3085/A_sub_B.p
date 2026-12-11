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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![Y3 : obj, Y4 : obj] : ((p_s(X1, Y3) & (![V5 : dat, V6 : dat] : ((dp_d(Y3, V5) & (dt_integer(V5) & dt_int_ge1(V5)) & dp_d(Y3, V6) & (dt_integer(V6) & dt_int_ge1(V6))) => ((V5 = V6)))) & p_s(X1, Y4) & (![V7 : dat, V8 : dat] : ((dp_d(Y4, V7) & (dt_integer(V7) & dt_int_ge1(V7)) & dp_d(Y4, V8) & (dt_integer(V8) & dt_int_ge1(V8))) => ((V7 = V8))))) => ((Y3 = Y4))))))).
tff(ax_2, axiom, (![X9 : obj] : ~(p_s(X9, X9)))).
tff(ax_3, axiom, (![X10 : obj, V11 : dat] : ~(dp_d(X10, V11) & $false))).
tff(ax_4, axiom, (![X12 : obj, V13 : dat, V14 : dat] : (($false & $false) => (V13 = V14)))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z23 : obj, W24 : dat] : ((named(X15) & named(Y16) & (![Y17 : obj] : (p_s(Y17, X15) => (?[Y18 : obj, Y19 : obj] : (p_r(Y18, Y17) & p_r(Y18, i_b) & p_r(Y19, Y17) & p_r(Y19, i_b) & (Y18 != Y19))))) & (![Y20 : obj] : (p_s(Y20, Y16) => (?[Y21 : obj, Y22 : obj] : (p_r(Y21, Y20) & p_r(Y21, i_b) & p_r(Y22, Y20) & p_r(Y22, i_b) & (Y21 != Y22))))) & named(Z23) & p_s(Z23, X15) & p_s(Z23, Y16) & dp_d(X15, W24) & dp_d(Y16, W24)) => (X15 = Y16)))).
tff(ax_6, axiom, (![X25 : obj, Y26 : obj, Z33 : obj, W34 : dat] : ((named(X25) & named(Y26) & ((?[Y27 : obj] : (p_r(X25, Y27) & (~(dp_d(Y27, lit_int_0))))) & (![Y28 : obj, Y29 : obj] : ((p_r(X25, Y28) & (~(dp_d(Y28, lit_int_0))) & p_r(X25, Y29) & (~(dp_d(Y29, lit_int_0)))) => ((Y28 = Y29))))) & ((?[Y30 : obj] : (p_r(Y26, Y30) & (~(dp_d(Y30, lit_int_0))))) & (![Y31 : obj, Y32 : obj] : ((p_r(Y26, Y31) & (~(dp_d(Y31, lit_int_0))) & p_r(Y26, Y32) & (~(dp_d(Y32, lit_int_0)))) => ((Y31 = Y32))))) & named(Z33) & p_s(X25, Z33) & p_s(Y26, Z33) & dp_d(X25, W34) & dp_d(Y26, W34)) => (X25 = Y26)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
