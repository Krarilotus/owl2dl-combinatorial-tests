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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ($false | (?[Y2 : obj] : (p_r(X1, Y2) & dp_d(Y2, lit_int_1))))))).
tff(ax_2, axiom, (![X3 : obj] : ~($false & (?[Y4 : obj] : (p_r(X3, Y4) & dp_d(Y4, lit_int_1)))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($false => (~((![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(Y7, X5) & dp_d(Y7, lit_int_0) & p_s(Y8, X5) & dp_d(Y8, lit_int_0) & p_s(Y9, X5) & dp_d(Y9, lit_int_0)) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))))).
tff(ax_4, axiom, (![X10 : obj] : ~(p_r(X10, X10)))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj] : (p_r(Y12, X11) => ~(p_r(X11, Y12))))).
tff(ax_6, axiom, (![X13 : obj, Y14 : obj, Z23 : obj] : ((named(X13) & named(Y14) & (?[Y15 : obj] : (p_s(Y15, X13) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y15, Y16) & c_A(Y16) & p_s(Y15, Y17) & c_A(Y17) & p_s(Y15, Y18) & c_A(Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))))) & (?[Y19 : obj] : (p_s(Y19, Y14) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y19, Y20) & c_A(Y20) & p_s(Y19, Y21) & c_A(Y21) & p_s(Y19, Y22) & c_A(Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))) & named(Z23) & $true & $true) => (X13 = Y14)))).
tff(ax_7, axiom, (![X24 : obj, Y25 : obj, Z46 : obj] : ((named(X24) & named(Y25) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y26, X24) & (?[Y28 : obj] : (p_r(Y28, Y26) & p_r(Y28, Y28))) & p_r(Y27, X24) & (?[Y29 : obj] : (p_r(Y29, Y27) & p_r(Y29, Y29))) & (Y26 != Y27))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, X24) & (?[Y33 : obj] : (p_r(Y33, Y30) & p_r(Y33, Y33))) & p_r(Y31, X24) & (?[Y34 : obj] : (p_r(Y34, Y31) & p_r(Y34, Y34))) & p_r(Y32, X24) & (?[Y35 : obj] : (p_r(Y35, Y32) & p_r(Y35, Y35)))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y36, Y25) & (?[Y38 : obj] : (p_r(Y38, Y36) & p_r(Y38, Y38))) & p_r(Y37, Y25) & (?[Y39 : obj] : (p_r(Y39, Y37) & p_r(Y39, Y39))) & (Y36 != Y37))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y40, Y25) & (?[Y43 : obj] : (p_r(Y43, Y40) & p_r(Y43, Y43))) & p_r(Y41, Y25) & (?[Y44 : obj] : (p_r(Y44, Y41) & p_r(Y44, Y44))) & p_r(Y42, Y25) & (?[Y45 : obj] : (p_r(Y45, Y42) & p_r(Y45, Y45)))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & named(Z46) & p_r(Z46, X24) & p_r(Z46, Y25)) => (X24 = Y25)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
