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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(X1, Y3) & ($true & (![Y6 : obj] : ~(p_r(Y6, Y3) & dp_d(Y6, lit_int_1)))) & p_s(X1, Y4) & ($true & (![Y7 : obj] : ~(p_r(Y7, Y4) & dp_d(Y7, lit_int_1)))) & p_s(X1, Y5) & ($true & (![Y8 : obj] : ~(p_r(Y8, Y5) & dp_d(Y8, lit_int_1))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj, Z11 : obj] : (($true & $true) => $true))).
tff(ax_3, axiom, (![X12 : obj, V13 : dat] : (dp_d(X12, V13) => ($true & (![Y14 : obj] : ~(p_s(X12, Y14) & (?[Y15 : obj, Y16 : obj] : (p_s(Y14, Y15) & p_r(Y15, Y15) & p_s(Y14, Y16) & p_r(Y16, Y16) & (Y15 != Y16))))))))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj, W37 : dat] : ((named(X17) & named(Y18) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(X17, Y19) & (?[Y22 : obj, Y23 : obj] : (p_r(Y19, Y22) & dp_d(Y22, lit_int_0) & p_r(Y19, Y23) & dp_d(Y23, lit_int_0) & (Y22 != Y23))) & p_s(X17, Y20) & (?[Y24 : obj, Y25 : obj] : (p_r(Y20, Y24) & dp_d(Y24, lit_int_0) & p_r(Y20, Y25) & dp_d(Y25, lit_int_0) & (Y24 != Y25))) & p_s(X17, Y21) & (?[Y26 : obj, Y27 : obj] : (p_r(Y21, Y26) & dp_d(Y26, lit_int_0) & p_r(Y21, Y27) & dp_d(Y27, lit_int_0) & (Y26 != Y27)))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y18, Y28) & (?[Y31 : obj, Y32 : obj] : (p_r(Y28, Y31) & dp_d(Y31, lit_int_0) & p_r(Y28, Y32) & dp_d(Y32, lit_int_0) & (Y31 != Y32))) & p_s(Y18, Y29) & (?[Y33 : obj, Y34 : obj] : (p_r(Y29, Y33) & dp_d(Y33, lit_int_0) & p_r(Y29, Y34) & dp_d(Y34, lit_int_0) & (Y33 != Y34))) & p_s(Y18, Y30) & (?[Y35 : obj, Y36 : obj] : (p_r(Y30, Y35) & dp_d(Y35, lit_int_0) & p_r(Y30, Y36) & dp_d(Y36, lit_int_0) & (Y35 != Y36)))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & dp_d(X17, W37) & dp_d(Y18, W37)) => (X17 = Y18)))).
tff(ax_5, axiom, (![X38 : obj, Y39 : obj, Z42 : obj, W43 : dat] : ((named(X38) & named(Y39) & (![V40 : dat] : ~($false & (~(((V40 = lit_int_0)))))) & (![V41 : dat] : ~($false & (~(((V41 = lit_int_0)))))) & named(Z42) & $true & $true & dp_d(X38, W43) & dp_d(Y39, W43)) => (X38 = Y39)))).
tff(ax_6, axiom, ~(p_s(i_a, i_b))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
