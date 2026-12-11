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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => p_r(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, X4 : obj, Y5 : obj] : ((p_r(X3, Y5) & p_r(X4, Y5)) => (X3 = X4)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_s(X6, Y7) => p_s(Y7, X6)))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => (?[Y10 : obj] : (p_s(X8, Y10) & (~(p_s(Y10, Y10)))))))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj, W37 : dat] : ((named(X11) & named(Y12) & (![Y13 : obj, Y14 : obj] : ((p_s(Y13, X11) & ((?[Y15 : obj, Y16 : obj] : (p_s(Y13, Y15) & $true & p_s(Y13, Y16) & $true & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y13, Y17) & $true & p_s(Y13, Y18) & $true & p_s(Y13, Y19) & $true) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & p_s(Y14, X11) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y14, Y20) & $true & p_s(Y14, Y21) & $true & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y14, Y22) & $true & p_s(Y14, Y23) & $true & p_s(Y14, Y24) & $true) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))))) => ((Y13 = Y14)))) & (![Y25 : obj, Y26 : obj] : ((p_s(Y25, Y12) & ((?[Y27 : obj, Y28 : obj] : (p_s(Y25, Y27) & $true & p_s(Y25, Y28) & $true & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y25, Y29) & $true & p_s(Y25, Y30) & $true & p_s(Y25, Y31) & $true) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) & p_s(Y26, Y12) & ((?[Y32 : obj, Y33 : obj] : (p_s(Y26, Y32) & $true & p_s(Y26, Y33) & $true & (Y32 != Y33))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_s(Y26, Y34) & $true & p_s(Y26, Y35) & $true & p_s(Y26, Y36) & $true) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))))) => ((Y25 = Y26)))) & dp_d(X11, W37) & dp_d(Y12, W37)) => (X11 = Y12)))).
tff(ax_6, axiom, (![X38 : obj, Y39 : obj, Z64 : obj] : ((named(X38) & named(Y39) & (![Y40 : obj, Y41 : obj] : ((p_r(Y40, X38) & ((?[Y42 : obj, Y43 : obj] : (p_s(Y40, Y42) & p_r(Y42, Y42) & p_s(Y40, Y43) & p_r(Y43, Y43) & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_s(Y40, Y44) & p_r(Y44, Y44) & p_s(Y40, Y45) & p_r(Y45, Y45) & p_s(Y40, Y46) & p_r(Y46, Y46)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) & p_r(Y41, X38) & ((?[Y47 : obj, Y48 : obj] : (p_s(Y41, Y47) & p_r(Y47, Y47) & p_s(Y41, Y48) & p_r(Y48, Y48) & (Y47 != Y48))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_s(Y41, Y49) & p_r(Y49, Y49) & p_s(Y41, Y50) & p_r(Y50, Y50) & p_s(Y41, Y51) & p_r(Y51, Y51)) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51)))))) => ((Y40 = Y41)))) & (![Y52 : obj, Y53 : obj] : ((p_r(Y52, Y39) & ((?[Y54 : obj, Y55 : obj] : (p_s(Y52, Y54) & p_r(Y54, Y54) & p_s(Y52, Y55) & p_r(Y55, Y55) & (Y54 != Y55))) & (![Y56 : obj, Y57 : obj, Y58 : obj] : ((p_s(Y52, Y56) & p_r(Y56, Y56) & p_s(Y52, Y57) & p_r(Y57, Y57) & p_s(Y52, Y58) & p_r(Y58, Y58)) => ((Y56 = Y57) | (Y56 = Y58) | (Y57 = Y58))))) & p_r(Y53, Y39) & ((?[Y59 : obj, Y60 : obj] : (p_s(Y53, Y59) & p_r(Y59, Y59) & p_s(Y53, Y60) & p_r(Y60, Y60) & (Y59 != Y60))) & (![Y61 : obj, Y62 : obj, Y63 : obj] : ((p_s(Y53, Y61) & p_r(Y61, Y61) & p_s(Y53, Y62) & p_r(Y62, Y62) & p_s(Y53, Y63) & p_r(Y63, Y63)) => ((Y61 = Y62) | (Y61 = Y63) | (Y62 = Y63)))))) => ((Y52 = Y53)))) & named(Z64) & p_r(Z64, X38) & p_r(Z64, Y39)) => (X38 = Y39)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
