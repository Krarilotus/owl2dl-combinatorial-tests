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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj] : (p_r(i_b, X1) => (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_r(Y2, X1) & $false & p_r(Y3, X1) & $false & p_r(Y4, X1) & $false) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))))).
tff(ax_2, axiom, (![X5 : obj, X6 : obj, Y7 : obj] : ((p_s(X5, Y7) & p_s(X6, Y7)) => (X5 = X6)))).
tff(ax_3, axiom, (![V8 : dat] : (dt_def_dt(V8) <=> ((V8 = lit_int_0))))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z31 : obj, W32 : dat] : ((named(X9) & named(Y10) & ((?[Y11 : obj, Y12 : obj] : (p_r(Y11, X9) & ($true & (![Y13 : obj] : ~(p_s(Y13, Y11) & p_s(Y13, i_b)))) & p_r(Y12, X9) & ($true & (![Y14 : obj] : ~(p_s(Y14, Y12) & p_s(Y14, i_b)))) & (Y11 != Y12))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, X9) & ($true & (![Y18 : obj] : ~(p_s(Y18, Y15) & p_s(Y18, i_b)))) & p_r(Y16, X9) & ($true & (![Y19 : obj] : ~(p_s(Y19, Y16) & p_s(Y19, i_b)))) & p_r(Y17, X9) & ($true & (![Y20 : obj] : ~(p_s(Y20, Y17) & p_s(Y20, i_b))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & ((?[Y21 : obj, Y22 : obj] : (p_r(Y21, Y10) & ($true & (![Y23 : obj] : ~(p_s(Y23, Y21) & p_s(Y23, i_b)))) & p_r(Y22, Y10) & ($true & (![Y24 : obj] : ~(p_s(Y24, Y22) & p_s(Y24, i_b)))) & (Y21 != Y22))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y10) & ($true & (![Y28 : obj] : ~(p_s(Y28, Y25) & p_s(Y28, i_b)))) & p_r(Y26, Y10) & ($true & (![Y29 : obj] : ~(p_s(Y29, Y26) & p_s(Y29, i_b)))) & p_r(Y27, Y10) & ($true & (![Y30 : obj] : ~(p_s(Y30, Y27) & p_s(Y30, i_b))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & named(Z31) & p_r(Z31, X9) & p_r(Z31, Y10) & dp_d(X9, W32) & dp_d(Y10, W32)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X33 : obj, Y34 : obj, Z47 : obj] : ((named(X33) & named(Y34) & (?[Y35 : obj] : (p_r(X33, Y35) & ((?[Y36 : obj, Y37 : obj] : (p_s(Y36, Y35) & p_s(Y36, i_b) & p_s(Y37, Y35) & p_s(Y37, i_b) & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(Y38, Y35) & p_s(Y38, i_b) & p_s(Y39, Y35) & p_s(Y39, i_b) & p_s(Y40, Y35) & p_s(Y40, i_b)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))))) & (?[Y41 : obj] : (p_r(Y34, Y41) & ((?[Y42 : obj, Y43 : obj] : (p_s(Y42, Y41) & p_s(Y42, i_b) & p_s(Y43, Y41) & p_s(Y43, i_b) & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_s(Y44, Y41) & p_s(Y44, i_b) & p_s(Y45, Y41) & p_s(Y45, i_b) & p_s(Y46, Y41) & p_s(Y46, i_b)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))))) & named(Z47) & p_r(X33, Z47) & p_r(Y34, Z47)) => (X33 = Y34)))).
tff(ax_6, axiom, (![X48 : obj, Y49 : obj, Z62 : obj] : ((named(X48) & named(Y49) & ($true & (![Y50 : obj] : ~(p_s(X48, Y50) & ((?[V51 : dat, V52 : dat] : (dp_d(Y50, V51) & dt_string(V51) & dp_d(Y50, V52) & dt_string(V52) & (V51 != V52))) & (![V53 : dat, V54 : dat, V55 : dat] : ((dp_d(Y50, V53) & dt_string(V53) & dp_d(Y50, V54) & dt_string(V54) & dp_d(Y50, V55) & dt_string(V55)) => ((V53 = V54) | (V53 = V55) | (V54 = V55)))))))) & ($true & (![Y56 : obj] : ~(p_s(Y49, Y56) & ((?[V57 : dat, V58 : dat] : (dp_d(Y56, V57) & dt_string(V57) & dp_d(Y56, V58) & dt_string(V58) & (V57 != V58))) & (![V59 : dat, V60 : dat, V61 : dat] : ((dp_d(Y56, V59) & dt_string(V59) & dp_d(Y56, V60) & dt_string(V60) & dp_d(Y56, V61) & dt_string(V61)) => ((V59 = V60) | (V59 = V61) | (V60 = V61)))))))) & named(Z62) & p_s(Z62, X48) & p_s(Z62, Y49)) => (X48 = Y49)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
