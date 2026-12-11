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
tff(ax_1, axiom, (![X1 : obj] : ~(dp_d(X1, lit_int_0) & (?[Y2 : obj] : (p_r(X1, Y2) & ((Y2 = i_a))))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => ((?[Y5 : obj] : (p_s(Y4, Y5) & (![Y6 : obj] : (p_s(Y5, Y6) => p_r(i_b, Y6))))) & (![Y7 : obj, Y8 : obj] : ((p_s(Y4, Y7) & (![Y9 : obj] : (p_s(Y7, Y9) => p_r(i_b, Y9))) & p_s(Y4, Y8) & (![Y10 : obj] : (p_s(Y8, Y10) => p_r(i_b, Y10)))) => ((Y7 = Y8)))))))).
tff(ax_3, axiom, (![X11 : obj, X12 : obj, Y13 : obj] : ((p_s(Y13, X11) & p_s(Y13, X12)) => (X11 = X12)))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj] : (p_s(Y15, X14) => ~(p_s(X14, Y15))))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z26 : obj, W27 : dat] : ((named(X16) & named(Y17) & (![Y18 : obj, Y19 : obj] : ((p_r(Y18, X16) & (?[Y20 : obj] : (p_r(Y18, Y20) & p_r(i_a, Y20))) & p_r(Y19, X16) & (?[Y21 : obj] : (p_r(Y19, Y21) & p_r(i_a, Y21)))) => ((Y18 = Y19)))) & (![Y22 : obj, Y23 : obj] : ((p_r(Y22, Y17) & (?[Y24 : obj] : (p_r(Y22, Y24) & p_r(i_a, Y24))) & p_r(Y23, Y17) & (?[Y25 : obj] : (p_r(Y23, Y25) & p_r(i_a, Y25)))) => ((Y22 = Y23)))) & named(Z26) & p_s(Z26, X16) & p_s(Z26, Y17) & dp_d(X16, W27) & dp_d(Y17, W27)) => (X16 = Y17)))).
tff(ax_6, axiom, (![X28 : obj, Y29 : obj, Z42 : obj] : ((named(X28) & named(Y29) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, X28) & (?[V33 : dat] : (dp_d(Y30, V33) & ((V33 = lit_int_0) | (V33 = lit_int_1)))) & p_s(Y31, X28) & (?[V34 : dat] : (dp_d(Y31, V34) & ((V34 = lit_int_0) | (V34 = lit_int_1)))) & p_s(Y32, X28) & (?[V35 : dat] : (dp_d(Y32, V35) & ((V35 = lit_int_0) | (V35 = lit_int_1))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y36, Y29) & (?[V39 : dat] : (dp_d(Y36, V39) & ((V39 = lit_int_0) | (V39 = lit_int_1)))) & p_s(Y37, Y29) & (?[V40 : dat] : (dp_d(Y37, V40) & ((V40 = lit_int_0) | (V40 = lit_int_1)))) & p_s(Y38, Y29) & (?[V41 : dat] : (dp_d(Y38, V41) & ((V41 = lit_int_0) | (V41 = lit_int_1))))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & named(Z42) & $true & $true) => (X28 = Y29)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
