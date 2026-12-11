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
tff(ax_1, axiom, (![X1 : obj] : (p_r(X1, i_b) => ((?[V2 : dat] : (dp_d(X1, V2) & (dt_integer(V2) & dt_int_le0(V2)))) & (![V3 : dat, V4 : dat] : ((dp_d(X1, V3) & (dt_integer(V3) & dt_int_le0(V3)) & dp_d(X1, V4) & (dt_integer(V4) & dt_int_le0(V4))) => ((V3 = V4)))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) <=> p_s(X5, Y6)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($true => (![Y9 : obj, Y10 : obj] : ((p_r(X7, Y9) & (?[V11 : dat, V12 : dat] : (dp_d(Y9, V11) & ((V11 = lit_int_0)) & dp_d(Y9, V12) & ((V12 = lit_int_0)) & (V11 != V12))) & p_r(X7, Y10) & (?[V13 : dat, V14 : dat] : (dp_d(Y10, V13) & ((V13 = lit_int_0)) & dp_d(Y10, V14) & ((V14 = lit_int_0)) & (V13 != V14)))) => ((Y9 = Y10))))))).
tff(ax_4, axiom, (![X15 : obj, V16 : dat] : (dp_d(X15, V16) <=> $false))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj, Z27 : obj, W28 : dat] : ((named(X17) & named(Y18) & (?[Y19 : obj] : (p_r(Y19, X17) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y19, Y20) & c_A(Y20) & p_s(Y19, Y21) & c_A(Y21) & p_s(Y19, Y22) & c_A(Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))) & (?[Y23 : obj] : (p_r(Y23, Y18) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y23, Y24) & c_A(Y24) & p_s(Y23, Y25) & c_A(Y25) & p_s(Y23, Y26) & c_A(Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))))) & named(Z27) & $true & $true & dp_d(X17, W28) & dp_d(Y18, W28)) => (X17 = Y18)))).
tff(ax_6, axiom, (![X29 : obj, Y30 : obj, Z31 : obj] : ((named(X29) & named(Y30) & (p_r(X29, X29) | $true) & (p_r(Y30, Y30) | $true) & named(Z31) & p_s(X29, Z31) & p_s(Y30, Z31)) => (X29 = Y30)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
