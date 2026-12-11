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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => (?[Y5 : obj, Y6 : obj] : (p_r(Y5, X3) & ($true & (![Y7 : obj] : ~(p_r(Y5, Y7) & p_s(Y7, Y7)))) & p_r(Y6, X3) & ($true & (![Y8 : obj] : ~(p_r(Y6, Y8) & p_s(Y8, Y8)))) & (Y5 != Y6)))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_s(X9, Y10) => (?[Y11 : obj, Y12 : obj] : (p_r(Y11, X9) & ((?[V13 : dat, V14 : dat] : (dp_d(Y11, V13) & dt_integer(V13) & dp_d(Y11, V14) & dt_integer(V14) & (V13 != V14))) & (![V15 : dat, V16 : dat, V17 : dat] : ((dp_d(Y11, V15) & dt_integer(V15) & dp_d(Y11, V16) & dt_integer(V16) & dp_d(Y11, V17) & dt_integer(V17)) => ((V15 = V16) | (V15 = V17) | (V16 = V17))))) & p_r(Y12, X9) & ((?[V18 : dat, V19 : dat] : (dp_d(Y12, V18) & dt_integer(V18) & dp_d(Y12, V19) & dt_integer(V19) & (V18 != V19))) & (![V20 : dat, V21 : dat, V22 : dat] : ((dp_d(Y12, V20) & dt_integer(V20) & dp_d(Y12, V21) & dt_integer(V21) & dp_d(Y12, V22) & dt_integer(V22)) => ((V20 = V21) | (V20 = V22) | (V21 = V22))))) & (Y11 != Y12)))))).
tff(ax_4, axiom, (![X23 : obj, X24 : obj, Y25 : obj] : ((p_s(Y25, X23) & p_s(Y25, X24)) => (X23 = X24)))).
tff(ax_5, axiom, (![X26 : obj, V27 : dat] : (dp_d(X26, V27) <=> $false))).
tff(ax_6, axiom, (![X28 : obj, Y29 : obj, Z50 : obj] : ((named(X28) & named(Y29) & ((?[Y30 : obj, Y31 : obj] : (p_r(X28, Y30) & (![Y32 : obj] : (p_s(Y32, Y30) => p_r(Y32, Y32))) & p_r(X28, Y31) & (![Y33 : obj] : (p_s(Y33, Y31) => p_r(Y33, Y33))) & (Y30 != Y31))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(X28, Y34) & (![Y37 : obj] : (p_s(Y37, Y34) => p_r(Y37, Y37))) & p_r(X28, Y35) & (![Y38 : obj] : (p_s(Y38, Y35) => p_r(Y38, Y38))) & p_r(X28, Y36) & (![Y39 : obj] : (p_s(Y39, Y36) => p_r(Y39, Y39)))) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) & ((?[Y40 : obj, Y41 : obj] : (p_r(Y29, Y40) & (![Y42 : obj] : (p_s(Y42, Y40) => p_r(Y42, Y42))) & p_r(Y29, Y41) & (![Y43 : obj] : (p_s(Y43, Y41) => p_r(Y43, Y43))) & (Y40 != Y41))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y29, Y44) & (![Y47 : obj] : (p_s(Y47, Y44) => p_r(Y47, Y47))) & p_r(Y29, Y45) & (![Y48 : obj] : (p_s(Y48, Y45) => p_r(Y48, Y48))) & p_r(Y29, Y46) & (![Y49 : obj] : (p_s(Y49, Y46) => p_r(Y49, Y49)))) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) & named(Z50) & p_s(X28, Z50) & p_s(Y29, Z50)) => (X28 = Y29)))).
