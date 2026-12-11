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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => $false))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_s(X3, X3)))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj, W10 : dat] : ((named(X4) & named(Y5) & (![Y6 : obj] : ~(p_r(Y6, X4) & (![Y7 : obj] : (p_r(Y6, Y7) => ((Y7 = i_b)))))) & (![Y8 : obj] : ~(p_r(Y8, Y5) & (![Y9 : obj] : (p_r(Y8, Y9) => ((Y9 = i_b)))))) & dp_d(X4, W10) & dp_d(Y5, W10)) => (X4 = Y5)))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z25 : obj] : ((named(X11) & named(Y12) & (![Y13 : obj] : ~(p_r(Y13, X11) & ((?[Y14 : obj, Y15 : obj] : (p_r(Y14, Y13) & p_r(Y14, i_b) & p_r(Y15, Y13) & p_r(Y15, i_b) & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y16, Y13) & p_r(Y16, i_b) & p_r(Y17, Y13) & p_r(Y17, i_b) & p_r(Y18, Y13) & p_r(Y18, i_b)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))))) & (![Y19 : obj] : ~(p_r(Y19, Y12) & ((?[Y20 : obj, Y21 : obj] : (p_r(Y20, Y19) & p_r(Y20, i_b) & p_r(Y21, Y19) & p_r(Y21, i_b) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y22, Y19) & p_r(Y22, i_b) & p_r(Y23, Y19) & p_r(Y23, i_b) & p_r(Y24, Y19) & p_r(Y24, i_b)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))))) & named(Z25) & $true & $true) => (X11 = Y12)))).
tff(ax_5, axiom, (![X26 : obj, Y27 : obj, Z40 : obj, W41 : dat] : ((named(X26) & named(Y27) & ((?[Y28 : obj] : (p_s(X26, Y28) & ($true & (![Y29 : obj] : ~(p_s(Y28, Y29) & p_r(Y29, Y29)))))) & (![Y30 : obj, Y31 : obj] : ((p_s(X26, Y30) & ($true & (![Y32 : obj] : ~(p_s(Y30, Y32) & p_r(Y32, Y32)))) & p_s(X26, Y31) & ($true & (![Y33 : obj] : ~(p_s(Y31, Y33) & p_r(Y33, Y33))))) => ((Y30 = Y31))))) & ((?[Y34 : obj] : (p_s(Y27, Y34) & ($true & (![Y35 : obj] : ~(p_s(Y34, Y35) & p_r(Y35, Y35)))))) & (![Y36 : obj, Y37 : obj] : ((p_s(Y27, Y36) & ($true & (![Y38 : obj] : ~(p_s(Y36, Y38) & p_r(Y38, Y38)))) & p_s(Y27, Y37) & ($true & (![Y39 : obj] : ~(p_s(Y37, Y39) & p_r(Y39, Y39))))) => ((Y36 = Y37))))) & named(Z40) & p_r(Z40, X26) & p_r(Z40, Y27) & dp_d(X26, W41) & dp_d(Y27, W41)) => (X26 = Y27)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
