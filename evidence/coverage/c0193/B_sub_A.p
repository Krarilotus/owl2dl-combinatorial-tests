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
tff(ax_1, axiom, (![X1 : obj] : ((![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_r(Y2, X1) & $true & p_r(Y3, X1) & $true & p_r(Y4, X1) & $true) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))) => c_B(X1)))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : ~(p_r(X5, Y6) & p_s(X5, Y6)))).
tff(ax_3, axiom, (![V7 : dat] : (dt_def_dt(V7) <=> (((V7 = lit_int_1)) | dt_integer(V7))))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z34 : obj, W35 : dat] : ((named(X8) & named(Y9) & (?[Y10 : obj, Y11 : obj] : (p_s(X8, Y10) & ((?[Y12 : obj, Y13 : obj] : (p_s(Y12, Y10) & c_B(Y12) & p_s(Y13, Y10) & c_B(Y13) & (Y12 != Y13))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, Y10) & c_B(Y14) & p_s(Y15, Y10) & c_B(Y15) & p_s(Y16, Y10) & c_B(Y16)) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & p_s(X8, Y11) & ((?[Y17 : obj, Y18 : obj] : (p_s(Y17, Y11) & c_B(Y17) & p_s(Y18, Y11) & c_B(Y18) & (Y17 != Y18))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y19, Y11) & c_B(Y19) & p_s(Y20, Y11) & c_B(Y20) & p_s(Y21, Y11) & c_B(Y21)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) & (Y10 != Y11))) & (?[Y22 : obj, Y23 : obj] : (p_s(Y9, Y22) & ((?[Y24 : obj, Y25 : obj] : (p_s(Y24, Y22) & c_B(Y24) & p_s(Y25, Y22) & c_B(Y25) & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y26, Y22) & c_B(Y26) & p_s(Y27, Y22) & c_B(Y27) & p_s(Y28, Y22) & c_B(Y28)) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & p_s(Y9, Y23) & ((?[Y29 : obj, Y30 : obj] : (p_s(Y29, Y23) & c_B(Y29) & p_s(Y30, Y23) & c_B(Y30) & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y31, Y23) & c_B(Y31) & p_s(Y32, Y23) & c_B(Y32) & p_s(Y33, Y23) & c_B(Y33)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & (Y22 != Y23))) & named(Z34) & p_r(Z34, X8) & p_r(Z34, Y9) & dp_d(X8, W35) & dp_d(Y9, W35)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X36 : obj, Y37 : obj, Z38 : obj] : ((named(X36) & named(Y37) & $true & $true & named(Z38) & p_r(Z38, X36) & p_r(Z38, Y37)) => (X36 = Y37)))).
tff(ax_6, axiom, (![X39 : obj, Y40 : obj, Z47 : obj, W48 : dat] : ((named(X39) & named(Y40) & (![Y41 : obj] : ~(p_r(X39, Y41) & (?[V42 : dat, V43 : dat] : (dp_d(Y41, V42) & ((V42 = lit_int_0) | (V42 = lit_int_1)) & dp_d(Y41, V43) & ((V43 = lit_int_0) | (V43 = lit_int_1)) & (V42 != V43))))) & (![Y44 : obj] : ~(p_r(Y40, Y44) & (?[V45 : dat, V46 : dat] : (dp_d(Y44, V45) & ((V45 = lit_int_0) | (V45 = lit_int_1)) & dp_d(Y44, V46) & ((V46 = lit_int_0) | (V46 = lit_int_1)) & (V45 != V46))))) & named(Z47) & p_s(Z47, X39) & p_s(Z47, Y40) & dp_d(X39, W48) & dp_d(Y40, W48)) => (X39 = Y40)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
