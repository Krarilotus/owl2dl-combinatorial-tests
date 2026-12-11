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
tff(ax_1, axiom, (![V1 : dat] : (dt_def_dt(V1) <=> ((dt_integer(V1) & dt_int_ge1(V1)) & $true)))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj, Z12 : obj, W13 : dat] : ((named(X2) & named(Y3) & (?[Y4 : obj, Y5 : obj] : (p_s(X2, Y4) & ($true & (![Y6 : obj] : ~(p_r(Y4, Y6) & $false))) & p_s(X2, Y5) & ($true & (![Y7 : obj] : ~(p_r(Y5, Y7) & $false))) & (Y4 != Y5))) & (?[Y8 : obj, Y9 : obj] : (p_s(Y3, Y8) & ($true & (![Y10 : obj] : ~(p_r(Y8, Y10) & $false))) & p_s(Y3, Y9) & ($true & (![Y11 : obj] : ~(p_r(Y9, Y11) & $false))) & (Y8 != Y9))) & named(Z12) & p_r(Z12, X2) & p_r(Z12, Y3) & dp_d(X2, W13) & dp_d(Y3, W13)) => (X2 = Y3)))).
tff(ax_3, axiom, (![X14 : obj, Y15 : obj, Z24 : obj, W25 : dat] : ((named(X14) & named(Y15) & (![Y16 : obj] : ~(p_r(Y16, X14) & ((?[V17 : dat] : (dp_d(Y16, V17) & (dt_integer(V17) & dt_int_le0(V17)))) & (![V18 : dat, V19 : dat] : ((dp_d(Y16, V18) & (dt_integer(V18) & dt_int_le0(V18)) & dp_d(Y16, V19) & (dt_integer(V19) & dt_int_le0(V19))) => ((V18 = V19))))))) & (![Y20 : obj] : ~(p_r(Y20, Y15) & ((?[V21 : dat] : (dp_d(Y20, V21) & (dt_integer(V21) & dt_int_le0(V21)))) & (![V22 : dat, V23 : dat] : ((dp_d(Y20, V22) & (dt_integer(V22) & dt_int_le0(V22)) & dp_d(Y20, V23) & (dt_integer(V23) & dt_int_le0(V23))) => ((V22 = V23))))))) & named(Z24) & p_r(Z24, X14) & p_r(Z24, Y15) & dp_d(X14, W25) & dp_d(Y15, W25)) => (X14 = Y15)))).
tff(ax_4, axiom, ((?[Y26 : obj] : (p_s(Y26, i_b) & ((?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y26) & ((Y27 = i_b)) & p_r(Y28, Y26) & ((Y28 = i_b)) & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y29, Y26) & ((Y29 = i_b)) & p_r(Y30, Y26) & ((Y30 = i_b)) & p_r(Y31, Y26) & ((Y31 = i_b))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))))) & (![Y32 : obj, Y33 : obj] : ((p_s(Y32, i_b) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y34, Y32) & ((Y34 = i_b)) & p_r(Y35, Y32) & ((Y35 = i_b)) & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y36, Y32) & ((Y36 = i_b)) & p_r(Y37, Y32) & ((Y37 = i_b)) & p_r(Y38, Y32) & ((Y38 = i_b))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) & p_s(Y33, i_b) & ((?[Y39 : obj, Y40 : obj] : (p_r(Y39, Y33) & ((Y39 = i_b)) & p_r(Y40, Y33) & ((Y40 = i_b)) & (Y39 != Y40))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_r(Y41, Y33) & ((Y41 = i_b)) & p_r(Y42, Y33) & ((Y42 = i_b)) & p_r(Y43, Y33) & ((Y43 = i_b))) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43)))))) => ((Y32 = Y33)))))).
tff(ax_5, axiom, dp_d(i_b, lit_int_1)).
tff(ax_6, axiom, (i_a != i_b)).
