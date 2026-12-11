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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_r(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => (?[Y5 : obj] : (p_s(Y5, X3) & ((?[Y6 : obj] : (p_r(Y6, Y5) & p_s(Y6, Y6))) & (![Y7 : obj, Y8 : obj] : ((p_r(Y7, Y5) & p_s(Y7, Y7) & p_r(Y8, Y5) & p_s(Y8, Y8)) => ((Y7 = Y8)))))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : ($true => (p_r(i_a, Y10) & $true)))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z17 : obj, W18 : dat] : ((named(X11) & named(Y12) & (?[Y13 : obj] : ($true & (?[Y14 : obj] : (p_r(Y13, Y14) & $true)))) & (?[Y15 : obj] : ($true & (?[Y16 : obj] : (p_r(Y15, Y16) & $true)))) & named(Z17) & p_s(Z17, X11) & p_s(Z17, Y12) & dp_d(X11, W18) & dp_d(Y12, W18)) => (X11 = Y12)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z33 : obj, W34 : dat] : ((named(X19) & named(Y20) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(X19, Y21) & (![V24 : dat] : ~(dp_d(Y21, V24) & dt_integer(V24))) & p_r(X19, Y22) & (![V25 : dat] : ~(dp_d(Y22, V25) & dt_integer(V25))) & p_r(X19, Y23) & (![V26 : dat] : ~(dp_d(Y23, V26) & dt_integer(V26)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y20, Y27) & (![V30 : dat] : ~(dp_d(Y27, V30) & dt_integer(V30))) & p_r(Y20, Y28) & (![V31 : dat] : ~(dp_d(Y28, V31) & dt_integer(V31))) & p_r(Y20, Y29) & (![V32 : dat] : ~(dp_d(Y29, V32) & dt_integer(V32)))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & named(Z33) & $true & $true & dp_d(X19, W34) & dp_d(Y20, W34)) => (X19 = Y20)))).
tff(ax_6, axiom, (?[Y35 : obj] : (p_s(i_a, Y35) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y36, Y35) & ((Y36 = i_a)) & p_r(Y37, Y35) & ((Y37 = i_a)) & p_r(Y38, Y35) & ((Y38 = i_a))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
