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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (?[Y3 : obj] : (p_r(Y3, Y2) & (![V4 : dat, V5 : dat, V6 : dat] : ((dp_d(Y3, V4) & ((V4 = lit_int_1)) & dp_d(Y3, V5) & ((V5 = lit_int_1)) & dp_d(Y3, V6) & ((V6 = lit_int_1))) => ((V4 = V5) | (V4 = V6) | (V5 = V6))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj, Y9 : obj] : ((p_s(X7, Y8) & p_s(X7, Y9)) => (Y8 = Y9)))).
tff(ax_3, axiom, (![V10 : dat] : (dt_def_dt(V10) <=> (((V10 = lit_int_0)) | (dt_integer(V10) & dt_int_ge1(V10)))))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z17 : obj, W18 : dat] : ((named(X11) & named(Y12) & (![Y13 : obj] : ~(p_r(Y13, X11) & (![Y14 : obj] : (p_r(Y13, Y14) => p_r(Y14, i_b))))) & (![Y15 : obj] : ~(p_r(Y15, Y12) & (![Y16 : obj] : (p_r(Y15, Y16) => p_r(Y16, i_b))))) & named(Z17) & p_r(Z17, X11) & p_r(Z17, Y12) & dp_d(X11, W18) & dp_d(Y12, W18)) => (X11 = Y12)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z45 : obj, W46 : dat] : ((named(X19) & named(Y20) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, X19) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y21) & p_s(i_b, Y24) & p_r(Y25, Y21) & p_s(i_b, Y25) & p_r(Y26, Y21) & p_s(i_b, Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & p_s(Y22, X19) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y27, Y22) & p_s(i_b, Y27) & p_r(Y28, Y22) & p_s(i_b, Y28) & p_r(Y29, Y22) & p_s(i_b, Y29)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & p_s(Y23, X19) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, Y23) & p_s(i_b, Y30) & p_r(Y31, Y23) & p_s(i_b, Y31) & p_r(Y32, Y23) & p_s(i_b, Y32)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y33, Y20) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y36, Y33) & p_s(i_b, Y36) & p_r(Y37, Y33) & p_s(i_b, Y37) & p_r(Y38, Y33) & p_s(i_b, Y38)) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & p_s(Y34, Y20) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y39, Y34) & p_s(i_b, Y39) & p_r(Y40, Y34) & p_s(i_b, Y40) & p_r(Y41, Y34) & p_s(i_b, Y41)) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))) & p_s(Y35, Y20) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_r(Y42, Y35) & p_s(i_b, Y42) & p_r(Y43, Y35) & p_s(i_b, Y43) & p_r(Y44, Y35) & p_s(i_b, Y44)) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44))))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))) & named(Z45) & p_r(Z45, X19) & p_r(Z45, Y20) & dp_d(X19, W46) & dp_d(Y20, W46)) => (X19 = Y20)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
