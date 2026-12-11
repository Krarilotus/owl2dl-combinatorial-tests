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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => (?[Y3 : obj] : (p_r(X1, Y3) & (?[Y4 : obj] : ($false & ((Y4 = i_a))))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : ($false => (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_r(X5, Y7) & (?[Y10 : obj] : (p_r(Y7, Y10) & $false)) & p_r(X5, Y8) & (?[Y11 : obj] : (p_r(Y8, Y11) & $false)) & p_r(X5, Y9) & (?[Y12 : obj] : (p_r(Y9, Y12) & $false))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))).
tff(ax_3, axiom, (![X13 : obj, V14 : dat] : (dp_d(X13, V14) <=> $false))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj, Z47 : obj, W48 : dat] : ((named(X15) & named(Y16) & ((?[Y17 : obj, Y18 : obj] : (p_s(X15, Y17) & (?[Y19 : obj, Y20 : obj] : (p_r(Y17, Y19) & dp_d(Y19, lit_int_0) & p_r(Y17, Y20) & dp_d(Y20, lit_int_0) & (Y19 != Y20))) & p_s(X15, Y18) & (?[Y21 : obj, Y22 : obj] : (p_r(Y18, Y21) & dp_d(Y21, lit_int_0) & p_r(Y18, Y22) & dp_d(Y22, lit_int_0) & (Y21 != Y22))) & (Y17 != Y18))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(X15, Y23) & (?[Y26 : obj, Y27 : obj] : (p_r(Y23, Y26) & dp_d(Y26, lit_int_0) & p_r(Y23, Y27) & dp_d(Y27, lit_int_0) & (Y26 != Y27))) & p_s(X15, Y24) & (?[Y28 : obj, Y29 : obj] : (p_r(Y24, Y28) & dp_d(Y28, lit_int_0) & p_r(Y24, Y29) & dp_d(Y29, lit_int_0) & (Y28 != Y29))) & p_s(X15, Y25) & (?[Y30 : obj, Y31 : obj] : (p_r(Y25, Y30) & dp_d(Y30, lit_int_0) & p_r(Y25, Y31) & dp_d(Y31, lit_int_0) & (Y30 != Y31)))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & ((?[Y32 : obj, Y33 : obj] : (p_s(Y16, Y32) & (?[Y34 : obj, Y35 : obj] : (p_r(Y32, Y34) & dp_d(Y34, lit_int_0) & p_r(Y32, Y35) & dp_d(Y35, lit_int_0) & (Y34 != Y35))) & p_s(Y16, Y33) & (?[Y36 : obj, Y37 : obj] : (p_r(Y33, Y36) & dp_d(Y36, lit_int_0) & p_r(Y33, Y37) & dp_d(Y37, lit_int_0) & (Y36 != Y37))) & (Y32 != Y33))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(Y16, Y38) & (?[Y41 : obj, Y42 : obj] : (p_r(Y38, Y41) & dp_d(Y41, lit_int_0) & p_r(Y38, Y42) & dp_d(Y42, lit_int_0) & (Y41 != Y42))) & p_s(Y16, Y39) & (?[Y43 : obj, Y44 : obj] : (p_r(Y39, Y43) & dp_d(Y43, lit_int_0) & p_r(Y39, Y44) & dp_d(Y44, lit_int_0) & (Y43 != Y44))) & p_s(Y16, Y40) & (?[Y45 : obj, Y46 : obj] : (p_r(Y40, Y45) & dp_d(Y45, lit_int_0) & p_r(Y40, Y46) & dp_d(Y46, lit_int_0) & (Y45 != Y46)))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & named(Z47) & p_s(Z47, X15) & p_s(Z47, Y16) & dp_d(X15, W48) & dp_d(Y16, W48)) => (X15 = Y16)))).
tff(ax_5, axiom, ~(p_r(i_b, i_b))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
