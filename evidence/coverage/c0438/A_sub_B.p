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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((?[V2 : dat] : (dp_d(X1, V2) & ((V2 = lit_int_0)))) | ((X1 = i_a) | (X1 = i_b)))))).
tff(ax_2, axiom, (![X3 : obj] : ~((?[V4 : dat] : (dp_d(X3, V4) & ((V4 = lit_int_0)))) & ((X3 = i_a) | (X3 = i_b))))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ~(dp_d(X5, V6) & $false))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat] : (dp_d(X7, V8) => (![Y9 : obj] : ($false => (![Y10 : obj] : (p_s(Y9, Y10) => c_B(Y10)))))))).
tff(ax_5, axiom, (![X11 : obj, V12 : dat] : (dp_d(X11, V12) => (((V12 = lit_int_0) | (V12 = lit_int_1)) | dt_string(V12))))).
tff(ax_6, axiom, (![X13 : obj, V14 : dat, V15 : dat] : (($false & $false) => (V14 = V15)))).
tff(ax_7, axiom, (![X16 : obj, Y17 : obj, Z38 : obj] : ((named(X16) & named(Y17) & ((?[Y18 : obj, Y19 : obj] : (p_r(Y18, X16) & (?[Y20 : obj] : (p_s(Y20, Y18) & ((Y20 = i_a) | (Y20 = i_b)))) & p_r(Y19, X16) & (?[Y21 : obj] : (p_s(Y21, Y19) & ((Y21 = i_a) | (Y21 = i_b)))) & (Y18 != Y19))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y22, X16) & (?[Y25 : obj] : (p_s(Y25, Y22) & ((Y25 = i_a) | (Y25 = i_b)))) & p_r(Y23, X16) & (?[Y26 : obj] : (p_s(Y26, Y23) & ((Y26 = i_a) | (Y26 = i_b)))) & p_r(Y24, X16) & (?[Y27 : obj] : (p_s(Y27, Y24) & ((Y27 = i_a) | (Y27 = i_b))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & ((?[Y28 : obj, Y29 : obj] : (p_r(Y28, Y17) & (?[Y30 : obj] : (p_s(Y30, Y28) & ((Y30 = i_a) | (Y30 = i_b)))) & p_r(Y29, Y17) & (?[Y31 : obj] : (p_s(Y31, Y29) & ((Y31 = i_a) | (Y31 = i_b)))) & (Y28 != Y29))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y32, Y17) & (?[Y35 : obj] : (p_s(Y35, Y32) & ((Y35 = i_a) | (Y35 = i_b)))) & p_r(Y33, Y17) & (?[Y36 : obj] : (p_s(Y36, Y33) & ((Y36 = i_a) | (Y36 = i_b)))) & p_r(Y34, Y17) & (?[Y37 : obj] : (p_s(Y37, Y34) & ((Y37 = i_a) | (Y37 = i_b))))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) & named(Z38) & p_r(X16, Z38) & p_r(Y17, Z38)) => (X16 = Y17)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
