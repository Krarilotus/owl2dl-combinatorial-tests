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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_r(Y2, Y3) & (![Y6 : obj] : (p_s(Y6, Y3) => c_B(Y6))) & p_r(Y2, Y4) & (![Y7 : obj] : (p_s(Y7, Y4) => c_B(Y7))) & p_r(Y2, Y5) & (![Y8 : obj] : (p_s(Y8, Y5) => c_B(Y8)))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X9 : obj, V10 : dat] : (dp_d(X9, V10) <=> $false))).
tff(ax_3, axiom, (![X11 : obj, V12 : dat, V13 : dat] : ((dp_d(X11, V12) & dp_d(X11, V13)) => (V12 = V13)))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj, Z32 : obj] : ((named(X14) & named(Y15) & (![Y16 : obj, Y17 : obj] : ((p_r(X14, Y16) & ((?[Y18 : obj] : (p_s(Y16, Y18) & c_B(Y18))) & (![Y19 : obj, Y20 : obj] : ((p_s(Y16, Y19) & c_B(Y19) & p_s(Y16, Y20) & c_B(Y20)) => ((Y19 = Y20))))) & p_r(X14, Y17) & ((?[Y21 : obj] : (p_s(Y17, Y21) & c_B(Y21))) & (![Y22 : obj, Y23 : obj] : ((p_s(Y17, Y22) & c_B(Y22) & p_s(Y17, Y23) & c_B(Y23)) => ((Y22 = Y23)))))) => ((Y16 = Y17)))) & (![Y24 : obj, Y25 : obj] : ((p_r(Y15, Y24) & ((?[Y26 : obj] : (p_s(Y24, Y26) & c_B(Y26))) & (![Y27 : obj, Y28 : obj] : ((p_s(Y24, Y27) & c_B(Y27) & p_s(Y24, Y28) & c_B(Y28)) => ((Y27 = Y28))))) & p_r(Y15, Y25) & ((?[Y29 : obj] : (p_s(Y25, Y29) & c_B(Y29))) & (![Y30 : obj, Y31 : obj] : ((p_s(Y25, Y30) & c_B(Y30) & p_s(Y25, Y31) & c_B(Y31)) => ((Y30 = Y31)))))) => ((Y24 = Y25)))) & named(Z32) & p_r(Z32, X14) & p_r(Z32, Y15)) => (X14 = Y15)))).
tff(ax_5, axiom, (![X33 : obj, Y34 : obj, Z47 : obj, W48 : dat] : ((named(X33) & named(Y34) & (?[Y35 : obj] : (p_s(X33, Y35) & ((?[Y36 : obj, Y37 : obj] : (p_s(Y35, Y36) & dp_d(Y36, lit_int_0) & p_s(Y35, Y37) & dp_d(Y37, lit_int_0) & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(Y35, Y38) & dp_d(Y38, lit_int_0) & p_s(Y35, Y39) & dp_d(Y39, lit_int_0) & p_s(Y35, Y40) & dp_d(Y40, lit_int_0)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))))) & (?[Y41 : obj] : (p_s(Y34, Y41) & ((?[Y42 : obj, Y43 : obj] : (p_s(Y41, Y42) & dp_d(Y42, lit_int_0) & p_s(Y41, Y43) & dp_d(Y43, lit_int_0) & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_s(Y41, Y44) & dp_d(Y44, lit_int_0) & p_s(Y41, Y45) & dp_d(Y45, lit_int_0) & p_s(Y41, Y46) & dp_d(Y46, lit_int_0)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))))) & named(Z47) & p_s(X33, Z47) & p_s(Y34, Z47) & dp_d(X33, W48) & dp_d(Y34, W48)) => (X33 = Y34)))).
tff(ax_6, axiom, p_r(i_a, i_a)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
