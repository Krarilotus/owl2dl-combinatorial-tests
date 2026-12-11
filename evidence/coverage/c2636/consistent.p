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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => ((?[Y5 : obj] : (p_s(Y5, X3) & (![Y6 : obj] : ~(p_r(Y5, Y6) & p_r(Y6, i_b))))) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, X3) & (![Y9 : obj] : ~(p_r(Y7, Y9) & p_r(Y9, i_b))) & p_s(Y8, X3) & (![Y10 : obj] : ~(p_r(Y8, Y10) & p_r(Y10, i_b)))) => ((Y7 = Y8)))))))).
tff(ax_3, axiom, (![X11 : obj] : p_r(X11, X11))).
tff(ax_4, axiom, (![X12 : obj, V13 : dat] : ($false => (((V13 = lit_int_0)) | (dt_integer(V13) & dt_int_le0(V13)))))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, Z28 : obj, W29 : dat] : ((named(X14) & named(Y15) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(X14, Y16) & (?[Y19 : obj] : (p_r(Y19, Y16) & p_s(Y19, Y19))) & p_r(X14, Y17) & (?[Y20 : obj] : (p_r(Y20, Y17) & p_s(Y20, Y20))) & p_r(X14, Y18) & (?[Y21 : obj] : (p_r(Y21, Y18) & p_s(Y21, Y21)))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y15, Y22) & (?[Y25 : obj] : (p_r(Y25, Y22) & p_s(Y25, Y25))) & p_r(Y15, Y23) & (?[Y26 : obj] : (p_r(Y26, Y23) & p_s(Y26, Y26))) & p_r(Y15, Y24) & (?[Y27 : obj] : (p_r(Y27, Y24) & p_s(Y27, Y27)))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & named(Z28) & p_r(Z28, X14) & p_r(Z28, Y15) & dp_d(X14, W29) & dp_d(Y15, W29)) => (X14 = Y15)))).
tff(ax_6, axiom, (![X30 : obj, Y31 : obj, Z40 : obj, W41 : dat] : ((named(X30) & named(Y31) & ($true & (![Y32 : obj] : ~(p_r(X30, Y32) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y32, Y33) & $false & p_s(Y32, Y34) & $false & p_s(Y32, Y35) & $false) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))))) & ($true & (![Y36 : obj] : ~(p_r(Y31, Y36) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_s(Y36, Y37) & $false & p_s(Y36, Y38) & $false & p_s(Y36, Y39) & $false) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39))))))) & named(Z40) & p_r(X30, Z40) & p_r(Y31, Z40) & dp_d(X30, W41) & dp_d(Y31, W41)) => (X30 = Y31)))).
