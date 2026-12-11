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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Y3 : obj] : ((p_s(X1, Y2) & p_s(X1, Y3)) => (Y2 = Y3)))).
tff(ax_2, axiom, (![X4 : obj] : p_r(X4, X4))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) => $true))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z21 : obj, W22 : dat] : ((named(X7) & named(Y8) & (?[Y9 : obj, Y10 : obj] : (p_s(Y9, X7) & (?[Y11 : obj, Y12 : obj] : (p_s(Y9, Y11) & p_r(Y11, Y11) & p_s(Y9, Y12) & p_r(Y12, Y12) & (Y11 != Y12))) & p_s(Y10, X7) & (?[Y13 : obj, Y14 : obj] : (p_s(Y10, Y13) & p_r(Y13, Y13) & p_s(Y10, Y14) & p_r(Y14, Y14) & (Y13 != Y14))) & (Y9 != Y10))) & (?[Y15 : obj, Y16 : obj] : (p_s(Y15, Y8) & (?[Y17 : obj, Y18 : obj] : (p_s(Y15, Y17) & p_r(Y17, Y17) & p_s(Y15, Y18) & p_r(Y18, Y18) & (Y17 != Y18))) & p_s(Y16, Y8) & (?[Y19 : obj, Y20 : obj] : (p_s(Y16, Y19) & p_r(Y19, Y19) & p_s(Y16, Y20) & p_r(Y20, Y20) & (Y19 != Y20))) & (Y15 != Y16))) & named(Z21) & p_r(Z21, X7) & p_r(Z21, Y8) & dp_d(X7, W22) & dp_d(Y8, W22)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, Z43 : obj] : ((named(X23) & named(Y24) & ((?[Y25 : obj] : (p_r(Y25, X23) & (![Y26 : obj, Y27 : obj] : ((p_s(Y25, Y26) & $false & p_s(Y25, Y27) & $false) => ((Y26 = Y27)))))) & (![Y28 : obj, Y29 : obj] : ((p_r(Y28, X23) & (![Y30 : obj, Y31 : obj] : ((p_s(Y28, Y30) & $false & p_s(Y28, Y31) & $false) => ((Y30 = Y31)))) & p_r(Y29, X23) & (![Y32 : obj, Y33 : obj] : ((p_s(Y29, Y32) & $false & p_s(Y29, Y33) & $false) => ((Y32 = Y33))))) => ((Y28 = Y29))))) & ((?[Y34 : obj] : (p_r(Y34, Y24) & (![Y35 : obj, Y36 : obj] : ((p_s(Y34, Y35) & $false & p_s(Y34, Y36) & $false) => ((Y35 = Y36)))))) & (![Y37 : obj, Y38 : obj] : ((p_r(Y37, Y24) & (![Y39 : obj, Y40 : obj] : ((p_s(Y37, Y39) & $false & p_s(Y37, Y40) & $false) => ((Y39 = Y40)))) & p_r(Y38, Y24) & (![Y41 : obj, Y42 : obj] : ((p_s(Y38, Y41) & $false & p_s(Y38, Y42) & $false) => ((Y41 = Y42))))) => ((Y37 = Y38))))) & named(Z43) & p_r(Z43, X23) & p_r(Z43, Y24)) => (X23 = Y24)))).
tff(ax_6, axiom, (![X44 : obj, Y45 : obj, Z46 : obj, W47 : dat] : ((named(X44) & named(Y45) & (p_s(X44, X44) & p_s(i_b, X44)) & (p_s(Y45, Y45) & p_s(i_b, Y45)) & named(Z46) & p_s(X44, Z46) & p_s(Y45, Z46) & dp_d(X44, W47) & dp_d(Y45, W47)) => (X44 = Y45)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
