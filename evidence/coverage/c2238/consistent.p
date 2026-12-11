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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (dp_d(X1, lit_int_1) | (![V2 : dat] : ~($false & ((V2 = lit_int_0) | (V2 = lit_int_1)))))))).
tff(ax_2, axiom, (![X3 : obj] : ~(dp_d(X3, lit_int_1) & (![V4 : dat] : ~($false & ((V4 = lit_int_0) | (V4 = lit_int_1))))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => (![Y7 : obj] : ($false => (?[Y8 : obj] : (p_r(Y8, Y7) & p_s(Y8, Y8)))))))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj] : ($false => $false))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj, Z37 : obj, W38 : dat] : ((named(X11) & named(Y12) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, X11) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y13, Y16) & c_A(Y16) & p_s(Y13, Y17) & c_A(Y17) & p_s(Y13, Y18) & c_A(Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & p_s(Y14, X11) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y14, Y19) & c_A(Y19) & p_s(Y14, Y20) & c_A(Y20) & p_s(Y14, Y21) & c_A(Y21)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))) & p_s(Y15, X11) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y15, Y22) & c_A(Y22) & p_s(Y15, Y23) & c_A(Y23) & p_s(Y15, Y24) & c_A(Y24)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y25, Y12) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y25, Y28) & c_A(Y28) & p_s(Y25, Y29) & c_A(Y29) & p_s(Y25, Y30) & c_A(Y30)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & p_s(Y26, Y12) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y26, Y31) & c_A(Y31) & p_s(Y26, Y32) & c_A(Y32) & p_s(Y26, Y33) & c_A(Y33)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))) & p_s(Y27, Y12) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_s(Y27, Y34) & c_A(Y34) & p_s(Y27, Y35) & c_A(Y35) & p_s(Y27, Y36) & c_A(Y36)) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & named(Z37) & p_s(X11, Z37) & p_s(Y12, Z37) & dp_d(X11, W38) & dp_d(Y12, W38)) => (X11 = Y12)))).
tff(ax_6, axiom, dp_d(i_b, lit_int_1)).
tff(ax_7, axiom, (i_a != i_b)).
