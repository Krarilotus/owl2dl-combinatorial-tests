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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_r(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => ~(p_r(X3, Y4))))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ($false => (?[Y7 : obj] : (p_r(X5, Y7) & $true))))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z16 : obj, W17 : dat] : ((named(X8) & named(Y9) & (![Y10 : obj] : ~(p_s(Y10, X8) & (![Y11 : obj, Y12 : obj] : ((p_s(Y10, Y11) & c_B(Y11) & p_s(Y10, Y12) & c_B(Y12)) => ((Y11 = Y12)))))) & (![Y13 : obj] : ~(p_s(Y13, Y9) & (![Y14 : obj, Y15 : obj] : ((p_s(Y13, Y14) & c_B(Y14) & p_s(Y13, Y15) & c_B(Y15)) => ((Y14 = Y15)))))) & named(Z16) & p_r(X8, Z16) & p_r(Y9, Z16) & dp_d(X8, W17) & dp_d(Y9, W17)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, Z80 : obj] : ((named(X18) & named(Y19) & ((?[Y20 : obj, Y21 : obj] : (p_r(X18, Y20) & ((?[Y22 : obj, Y23 : obj] : (p_s(Y20, Y22) & ((Y22 = i_a) | (Y22 = i_b)) & p_s(Y20, Y23) & ((Y23 = i_a) | (Y23 = i_b)) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y20, Y24) & ((Y24 = i_a) | (Y24 = i_b)) & p_s(Y20, Y25) & ((Y25 = i_a) | (Y25 = i_b)) & p_s(Y20, Y26) & ((Y26 = i_a) | (Y26 = i_b))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) & p_r(X18, Y21) & ((?[Y27 : obj, Y28 : obj] : (p_s(Y21, Y27) & ((Y27 = i_a) | (Y27 = i_b)) & p_s(Y21, Y28) & ((Y28 = i_a) | (Y28 = i_b)) & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y21, Y29) & ((Y29 = i_a) | (Y29 = i_b)) & p_s(Y21, Y30) & ((Y30 = i_a) | (Y30 = i_b)) & p_s(Y21, Y31) & ((Y31 = i_a) | (Y31 = i_b))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) & (Y20 != Y21))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(X18, Y32) & ((?[Y35 : obj, Y36 : obj] : (p_s(Y32, Y35) & ((Y35 = i_a) | (Y35 = i_b)) & p_s(Y32, Y36) & ((Y36 = i_a) | (Y36 = i_b)) & (Y35 != Y36))) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_s(Y32, Y37) & ((Y37 = i_a) | (Y37 = i_b)) & p_s(Y32, Y38) & ((Y38 = i_a) | (Y38 = i_b)) & p_s(Y32, Y39) & ((Y39 = i_a) | (Y39 = i_b))) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39))))) & p_r(X18, Y33) & ((?[Y40 : obj, Y41 : obj] : (p_s(Y33, Y40) & ((Y40 = i_a) | (Y40 = i_b)) & p_s(Y33, Y41) & ((Y41 = i_a) | (Y41 = i_b)) & (Y40 != Y41))) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_s(Y33, Y42) & ((Y42 = i_a) | (Y42 = i_b)) & p_s(Y33, Y43) & ((Y43 = i_a) | (Y43 = i_b)) & p_s(Y33, Y44) & ((Y44 = i_a) | (Y44 = i_b))) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44))))) & p_r(X18, Y34) & ((?[Y45 : obj, Y46 : obj] : (p_s(Y34, Y45) & ((Y45 = i_a) | (Y45 = i_b)) & p_s(Y34, Y46) & ((Y46 = i_a) | (Y46 = i_b)) & (Y45 != Y46))) & (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_s(Y34, Y47) & ((Y47 = i_a) | (Y47 = i_b)) & p_s(Y34, Y48) & ((Y48 = i_a) | (Y48 = i_b)) & p_s(Y34, Y49) & ((Y49 = i_a) | (Y49 = i_b))) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49)))))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) & ((?[Y50 : obj, Y51 : obj] : (p_r(Y19, Y50) & ((?[Y52 : obj, Y53 : obj] : (p_s(Y50, Y52) & ((Y52 = i_a) | (Y52 = i_b)) & p_s(Y50, Y53) & ((Y53 = i_a) | (Y53 = i_b)) & (Y52 != Y53))) & (![Y54 : obj, Y55 : obj, Y56 : obj] : ((p_s(Y50, Y54) & ((Y54 = i_a) | (Y54 = i_b)) & p_s(Y50, Y55) & ((Y55 = i_a) | (Y55 = i_b)) & p_s(Y50, Y56) & ((Y56 = i_a) | (Y56 = i_b))) => ((Y54 = Y55) | (Y54 = Y56) | (Y55 = Y56))))) & p_r(Y19, Y51) & ((?[Y57 : obj, Y58 : obj] : (p_s(Y51, Y57) & ((Y57 = i_a) | (Y57 = i_b)) & p_s(Y51, Y58) & ((Y58 = i_a) | (Y58 = i_b)) & (Y57 != Y58))) & (![Y59 : obj, Y60 : obj, Y61 : obj] : ((p_s(Y51, Y59) & ((Y59 = i_a) | (Y59 = i_b)) & p_s(Y51, Y60) & ((Y60 = i_a) | (Y60 = i_b)) & p_s(Y51, Y61) & ((Y61 = i_a) | (Y61 = i_b))) => ((Y59 = Y60) | (Y59 = Y61) | (Y60 = Y61))))) & (Y50 != Y51))) & (![Y62 : obj, Y63 : obj, Y64 : obj] : ((p_r(Y19, Y62) & ((?[Y65 : obj, Y66 : obj] : (p_s(Y62, Y65) & ((Y65 = i_a) | (Y65 = i_b)) & p_s(Y62, Y66) & ((Y66 = i_a) | (Y66 = i_b)) & (Y65 != Y66))) & (![Y67 : obj, Y68 : obj, Y69 : obj] : ((p_s(Y62, Y67) & ((Y67 = i_a) | (Y67 = i_b)) & p_s(Y62, Y68) & ((Y68 = i_a) | (Y68 = i_b)) & p_s(Y62, Y69) & ((Y69 = i_a) | (Y69 = i_b))) => ((Y67 = Y68) | (Y67 = Y69) | (Y68 = Y69))))) & p_r(Y19, Y63) & ((?[Y70 : obj, Y71 : obj] : (p_s(Y63, Y70) & ((Y70 = i_a) | (Y70 = i_b)) & p_s(Y63, Y71) & ((Y71 = i_a) | (Y71 = i_b)) & (Y70 != Y71))) & (![Y72 : obj, Y73 : obj, Y74 : obj] : ((p_s(Y63, Y72) & ((Y72 = i_a) | (Y72 = i_b)) & p_s(Y63, Y73) & ((Y73 = i_a) | (Y73 = i_b)) & p_s(Y63, Y74) & ((Y74 = i_a) | (Y74 = i_b))) => ((Y72 = Y73) | (Y72 = Y74) | (Y73 = Y74))))) & p_r(Y19, Y64) & ((?[Y75 : obj, Y76 : obj] : (p_s(Y64, Y75) & ((Y75 = i_a) | (Y75 = i_b)) & p_s(Y64, Y76) & ((Y76 = i_a) | (Y76 = i_b)) & (Y75 != Y76))) & (![Y77 : obj, Y78 : obj, Y79 : obj] : ((p_s(Y64, Y77) & ((Y77 = i_a) | (Y77 = i_b)) & p_s(Y64, Y78) & ((Y78 = i_a) | (Y78 = i_b)) & p_s(Y64, Y79) & ((Y79 = i_a) | (Y79 = i_b))) => ((Y77 = Y78) | (Y77 = Y79) | (Y78 = Y79)))))) => ((Y62 = Y63) | (Y62 = Y64) | (Y63 = Y64))))) & named(Z80) & p_r(Z80, X18) & p_r(Z80, Y19)) => (X18 = Y19)))).
tff(ax_6, axiom, (![X81 : obj, Y82 : obj, W87 : dat] : ((named(X81) & named(Y82) & (![Y83 : obj] : ~(p_s(Y83, X81) & (?[V84 : dat] : ($false & dt_string(V84))))) & (![Y85 : obj] : ~(p_s(Y85, Y82) & (?[V86 : dat] : ($false & dt_string(V86))))) & dp_d(X81, W87) & dp_d(Y82, W87)) => (X81 = Y82)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
