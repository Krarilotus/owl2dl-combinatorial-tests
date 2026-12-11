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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (![Y3 : obj] : ~(p_r(Y3, X1) & ((?[V4 : dat, V5 : dat] : (dp_d(Y3, V4) & ((V4 = lit_int_0) | (V4 = lit_int_1)) & dp_d(Y3, V5) & ((V5 = lit_int_0) | (V5 = lit_int_1)) & (V4 != V5))) & (![V6 : dat, V7 : dat, V8 : dat] : ((dp_d(Y3, V6) & ((V6 = lit_int_0) | (V6 = lit_int_1)) & dp_d(Y3, V7) & ((V7 = lit_int_0) | (V7 = lit_int_1)) & dp_d(Y3, V8) & ((V8 = lit_int_0) | (V8 = lit_int_1))) => ((V6 = V7) | (V6 = V8) | (V7 = V8)))))))))).
tff(ax_2, axiom, (![X9 : obj, V10 : dat] : ($false => ((dt_integer(V10) & dt_int_le0(V10)) & dt_string(V10))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj, Z25 : obj, W26 : dat] : ((named(X11) & named(Y12) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(X11, Y13) & (![V16 : dat] : ($false => $true)) & p_s(X11, Y14) & (![V17 : dat] : ($false => $true)) & p_s(X11, Y15) & (![V18 : dat] : ($false => $true))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y12, Y19) & (![V22 : dat] : ($false => $true)) & p_s(Y12, Y20) & (![V23 : dat] : ($false => $true)) & p_s(Y12, Y21) & (![V24 : dat] : ($false => $true))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))) & named(Z25) & p_s(Z25, X11) & p_s(Z25, Y12) & dp_d(X11, W26) & dp_d(Y12, W26)) => (X11 = Y12)))).
tff(ax_4, axiom, (![X27 : obj, Y28 : obj, Z41 : obj] : ((named(X27) & named(Y28) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(X27, Y29) & (?[V32 : dat] : (dp_d(Y29, V32) & dt_integer(V32))) & p_s(X27, Y30) & (?[V33 : dat] : (dp_d(Y30, V33) & dt_integer(V33))) & p_s(X27, Y31) & (?[V34 : dat] : (dp_d(Y31, V34) & dt_integer(V34)))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y28, Y35) & (?[V38 : dat] : (dp_d(Y35, V38) & dt_integer(V38))) & p_s(Y28, Y36) & (?[V39 : dat] : (dp_d(Y36, V39) & dt_integer(V39))) & p_s(Y28, Y37) & (?[V40 : dat] : (dp_d(Y37, V40) & dt_integer(V40)))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37)))) & named(Z41) & p_s(X27, Z41) & p_s(Y28, Z41)) => (X27 = Y28)))).
tff(ax_5, axiom, (![X42 : obj, Y43 : obj, Z44 : obj, W45 : dat] : ((named(X42) & named(Y43) & (p_s(X42, X42) & p_r(X42, i_a)) & (p_s(Y43, Y43) & p_r(Y43, i_a)) & named(Z44) & p_r(Z44, X42) & p_r(Z44, Y43) & dp_d(X42, W45) & dp_d(Y43, W45)) => (X42 = Y43)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
