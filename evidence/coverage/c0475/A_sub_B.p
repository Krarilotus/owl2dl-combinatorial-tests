% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ((?[Y3 : obj] : (p_s(Y3, X1) & ((?[Y4 : obj] : (p_s(Y3, Y4) & p_s(i_a, Y4))) & (![Y5 : obj, Y6 : obj] : ((p_s(Y3, Y5) & p_s(i_a, Y5) & p_s(Y3, Y6) & p_s(i_a, Y6)) => ((Y5 = Y6))))))) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, X1) & ((?[Y9 : obj] : (p_s(Y7, Y9) & p_s(i_a, Y9))) & (![Y10 : obj, Y11 : obj] : ((p_s(Y7, Y10) & p_s(i_a, Y10) & p_s(Y7, Y11) & p_s(i_a, Y11)) => ((Y10 = Y11))))) & p_s(Y8, X1) & ((?[Y12 : obj] : (p_s(Y8, Y12) & p_s(i_a, Y12))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y8, Y13) & p_s(i_a, Y13) & p_s(Y8, Y14) & p_s(i_a, Y14)) => ((Y13 = Y14)))))) => ((Y7 = Y8)))))))).
tff(ax_2, axiom, (![X15 : obj, Y16 : obj] : (p_s(X15, Y16) => ((?[Y17 : obj] : (p_r(Y16, Y17) & ((?[V18 : dat, V19 : dat] : (dp_d(Y17, V18) & ((V18 = lit_int_0)) & dp_d(Y17, V19) & ((V19 = lit_int_0)) & (V18 != V19))) & (![V20 : dat, V21 : dat, V22 : dat] : ((dp_d(Y17, V20) & ((V20 = lit_int_0)) & dp_d(Y17, V21) & ((V21 = lit_int_0)) & dp_d(Y17, V22) & ((V22 = lit_int_0))) => ((V20 = V21) | (V20 = V22) | (V21 = V22))))))) & (![Y23 : obj, Y24 : obj] : ((p_r(Y16, Y23) & ((?[V25 : dat, V26 : dat] : (dp_d(Y23, V25) & ((V25 = lit_int_0)) & dp_d(Y23, V26) & ((V26 = lit_int_0)) & (V25 != V26))) & (![V27 : dat, V28 : dat, V29 : dat] : ((dp_d(Y23, V27) & ((V27 = lit_int_0)) & dp_d(Y23, V28) & ((V28 = lit_int_0)) & dp_d(Y23, V29) & ((V29 = lit_int_0))) => ((V27 = V28) | (V27 = V29) | (V28 = V29))))) & p_r(Y16, Y24) & ((?[V30 : dat, V31 : dat] : (dp_d(Y24, V30) & ((V30 = lit_int_0)) & dp_d(Y24, V31) & ((V31 = lit_int_0)) & (V30 != V31))) & (![V32 : dat, V33 : dat, V34 : dat] : ((dp_d(Y24, V32) & ((V32 = lit_int_0)) & dp_d(Y24, V33) & ((V33 = lit_int_0)) & dp_d(Y24, V34) & ((V34 = lit_int_0))) => ((V32 = V33) | (V32 = V34) | (V33 = V34)))))) => ((Y23 = Y24)))))))).
tff(ax_3, axiom, (![X35 : obj, Y36 : obj, Y37 : obj] : ((p_s(X35, Y36) & p_s(X35, Y37)) => (Y36 = Y37)))).
tff(ax_4, axiom, (![X38 : obj, V39 : dat] : (dp_d(X38, V39) <=> $false))).
tff(ax_5, axiom, (![Y40 : obj, Y41 : obj] : ((p_r(Y40, i_b) & (?[Y42 : obj] : (p_s(Y40, Y42) & $false)) & p_r(Y41, i_b) & (?[Y43 : obj] : (p_s(Y41, Y43) & $false))) => ((Y40 = Y41))))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
