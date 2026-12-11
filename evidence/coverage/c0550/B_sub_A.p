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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) <=> p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (![Y5 : obj, Y6 : obj] : ((p_r(Y5, X3) & ((?[V7 : dat, V8 : dat] : ($false & (dt_integer(V7) & dt_int_le0(V7)) & $false & (dt_integer(V8) & dt_int_le0(V8)) & (V7 != V8))) & (![V9 : dat, V10 : dat, V11 : dat] : (($false & (dt_integer(V9) & dt_int_le0(V9)) & $false & (dt_integer(V10) & dt_int_le0(V10)) & $false & (dt_integer(V11) & dt_int_le0(V11))) => ((V9 = V10) | (V9 = V11) | (V10 = V11))))) & p_r(Y6, X3) & ((?[V12 : dat, V13 : dat] : ($false & (dt_integer(V12) & dt_int_le0(V12)) & $false & (dt_integer(V13) & dt_int_le0(V13)) & (V12 != V13))) & (![V14 : dat, V15 : dat, V16 : dat] : (($false & (dt_integer(V14) & dt_int_le0(V14)) & $false & (dt_integer(V15) & dt_int_le0(V15)) & $false & (dt_integer(V16) & dt_int_le0(V16))) => ((V14 = V15) | (V14 = V16) | (V15 = V16)))))) => ((Y5 = Y6))))))).
tff(ax_3, axiom, (![X17 : obj, Y18 : obj] : ($false => ($true & (![Y19 : obj] : ~(p_s(Y19, X17) & (?[Y20 : obj] : (p_s(Y20, Y19) & $false)))))))).
tff(ax_4, axiom, (![X21 : obj, V22 : dat, V23 : dat] : (($false & $false) => (V22 = V23)))).
tff(ax_5, axiom, (![V24 : dat] : (dt_def_dt(V24) <=> (((V24 = lit_int_0)) | dt_string(V24))))).
tff(ax_6, axiom, (![X25 : obj, Y26 : obj, W51 : dat] : ((named(X25) & named(Y26) & (![Y27 : obj, Y28 : obj] : ((p_s(X25, Y27) & ((?[Y29 : obj, Y30 : obj] : (p_s(Y29, Y27) & p_r(Y29, Y29) & p_s(Y30, Y27) & p_r(Y30, Y30) & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y31, Y27) & p_r(Y31, Y31) & p_s(Y32, Y27) & p_r(Y32, Y32) & p_s(Y33, Y27) & p_r(Y33, Y33)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_s(X25, Y28) & ((?[Y34 : obj, Y35 : obj] : (p_s(Y34, Y28) & p_r(Y34, Y34) & p_s(Y35, Y28) & p_r(Y35, Y35) & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y36, Y28) & p_r(Y36, Y36) & p_s(Y37, Y28) & p_r(Y37, Y37) & p_s(Y38, Y28) & p_r(Y38, Y38)) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))))) => ((Y27 = Y28)))) & (![Y39 : obj, Y40 : obj] : ((p_s(Y26, Y39) & ((?[Y41 : obj, Y42 : obj] : (p_s(Y41, Y39) & p_r(Y41, Y41) & p_s(Y42, Y39) & p_r(Y42, Y42) & (Y41 != Y42))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_s(Y43, Y39) & p_r(Y43, Y43) & p_s(Y44, Y39) & p_r(Y44, Y44) & p_s(Y45, Y39) & p_r(Y45, Y45)) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45))))) & p_s(Y26, Y40) & ((?[Y46 : obj, Y47 : obj] : (p_s(Y46, Y40) & p_r(Y46, Y46) & p_s(Y47, Y40) & p_r(Y47, Y47) & (Y46 != Y47))) & (![Y48 : obj, Y49 : obj, Y50 : obj] : ((p_s(Y48, Y40) & p_r(Y48, Y48) & p_s(Y49, Y40) & p_r(Y49, Y49) & p_s(Y50, Y40) & p_r(Y50, Y50)) => ((Y48 = Y49) | (Y48 = Y50) | (Y49 = Y50)))))) => ((Y39 = Y40)))) & dp_d(X25, W51) & dp_d(Y26, W51)) => (X25 = Y26)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
