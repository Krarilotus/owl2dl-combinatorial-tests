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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_r(Y3, X1) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y3, Y6) & p_r(Y6, i_a) & p_r(Y3, Y7) & p_r(Y7, i_a) & p_r(Y3, Y8) & p_r(Y8, i_a)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & p_r(Y4, X1) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y4, Y9) & p_r(Y9, i_a) & p_r(Y4, Y10) & p_r(Y10, i_a) & p_r(Y4, Y11) & p_r(Y11, i_a)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_r(Y5, X1) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y5, Y12) & p_r(Y12, i_a) & p_r(Y5, Y13) & p_r(Y13, i_a) & p_r(Y5, Y14) & p_r(Y14, i_a)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X15 : obj, Y16 : obj] : (p_s(Y16, X15) => (![Y17 : obj] : (p_s(X15, Y17) => (?[Y18 : obj] : (p_s(Y18, Y17) & $false))))))).
tff(ax_3, axiom, (![X19 : obj, X20 : obj, Y21 : obj] : ((p_r(X19, Y21) & p_r(X20, Y21)) => (X19 = X20)))).
tff(ax_4, axiom, (![X22 : obj, V23 : dat, V24 : dat] : ((dp_d(X22, V23) & dp_d(X22, V24)) => (V23 = V24)))).
tff(ax_5, axiom, (![X25 : obj, Y26 : obj, Z87 : obj] : ((named(X25) & named(Y26) & ((?[Y27 : obj, Y28 : obj] : (p_s(X25, Y27) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y27, Y29) & p_r(Y29, i_a) & p_r(Y27, Y30) & p_r(Y30, i_a) & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y27, Y31) & p_r(Y31, i_a) & p_r(Y27, Y32) & p_r(Y32, i_a) & p_r(Y27, Y33) & p_r(Y33, i_a)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_s(X25, Y28) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y28, Y34) & p_r(Y34, i_a) & p_r(Y28, Y35) & p_r(Y35, i_a) & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y28, Y36) & p_r(Y36, i_a) & p_r(Y28, Y37) & p_r(Y37, i_a) & p_r(Y28, Y38) & p_r(Y38, i_a)) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) & (Y27 != Y28))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(X25, Y39) & ((?[Y42 : obj, Y43 : obj] : (p_r(Y39, Y42) & p_r(Y42, i_a) & p_r(Y39, Y43) & p_r(Y43, i_a) & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y39, Y44) & p_r(Y44, i_a) & p_r(Y39, Y45) & p_r(Y45, i_a) & p_r(Y39, Y46) & p_r(Y46, i_a)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) & p_s(X25, Y40) & ((?[Y47 : obj, Y48 : obj] : (p_r(Y40, Y47) & p_r(Y47, i_a) & p_r(Y40, Y48) & p_r(Y48, i_a) & (Y47 != Y48))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_r(Y40, Y49) & p_r(Y49, i_a) & p_r(Y40, Y50) & p_r(Y50, i_a) & p_r(Y40, Y51) & p_r(Y51, i_a)) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51))))) & p_s(X25, Y41) & ((?[Y52 : obj, Y53 : obj] : (p_r(Y41, Y52) & p_r(Y52, i_a) & p_r(Y41, Y53) & p_r(Y53, i_a) & (Y52 != Y53))) & (![Y54 : obj, Y55 : obj, Y56 : obj] : ((p_r(Y41, Y54) & p_r(Y54, i_a) & p_r(Y41, Y55) & p_r(Y55, i_a) & p_r(Y41, Y56) & p_r(Y56, i_a)) => ((Y54 = Y55) | (Y54 = Y56) | (Y55 = Y56)))))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & ((?[Y57 : obj, Y58 : obj] : (p_s(Y26, Y57) & ((?[Y59 : obj, Y60 : obj] : (p_r(Y57, Y59) & p_r(Y59, i_a) & p_r(Y57, Y60) & p_r(Y60, i_a) & (Y59 != Y60))) & (![Y61 : obj, Y62 : obj, Y63 : obj] : ((p_r(Y57, Y61) & p_r(Y61, i_a) & p_r(Y57, Y62) & p_r(Y62, i_a) & p_r(Y57, Y63) & p_r(Y63, i_a)) => ((Y61 = Y62) | (Y61 = Y63) | (Y62 = Y63))))) & p_s(Y26, Y58) & ((?[Y64 : obj, Y65 : obj] : (p_r(Y58, Y64) & p_r(Y64, i_a) & p_r(Y58, Y65) & p_r(Y65, i_a) & (Y64 != Y65))) & (![Y66 : obj, Y67 : obj, Y68 : obj] : ((p_r(Y58, Y66) & p_r(Y66, i_a) & p_r(Y58, Y67) & p_r(Y67, i_a) & p_r(Y58, Y68) & p_r(Y68, i_a)) => ((Y66 = Y67) | (Y66 = Y68) | (Y67 = Y68))))) & (Y57 != Y58))) & (![Y69 : obj, Y70 : obj, Y71 : obj] : ((p_s(Y26, Y69) & ((?[Y72 : obj, Y73 : obj] : (p_r(Y69, Y72) & p_r(Y72, i_a) & p_r(Y69, Y73) & p_r(Y73, i_a) & (Y72 != Y73))) & (![Y74 : obj, Y75 : obj, Y76 : obj] : ((p_r(Y69, Y74) & p_r(Y74, i_a) & p_r(Y69, Y75) & p_r(Y75, i_a) & p_r(Y69, Y76) & p_r(Y76, i_a)) => ((Y74 = Y75) | (Y74 = Y76) | (Y75 = Y76))))) & p_s(Y26, Y70) & ((?[Y77 : obj, Y78 : obj] : (p_r(Y70, Y77) & p_r(Y77, i_a) & p_r(Y70, Y78) & p_r(Y78, i_a) & (Y77 != Y78))) & (![Y79 : obj, Y80 : obj, Y81 : obj] : ((p_r(Y70, Y79) & p_r(Y79, i_a) & p_r(Y70, Y80) & p_r(Y80, i_a) & p_r(Y70, Y81) & p_r(Y81, i_a)) => ((Y79 = Y80) | (Y79 = Y81) | (Y80 = Y81))))) & p_s(Y26, Y71) & ((?[Y82 : obj, Y83 : obj] : (p_r(Y71, Y82) & p_r(Y82, i_a) & p_r(Y71, Y83) & p_r(Y83, i_a) & (Y82 != Y83))) & (![Y84 : obj, Y85 : obj, Y86 : obj] : ((p_r(Y71, Y84) & p_r(Y84, i_a) & p_r(Y71, Y85) & p_r(Y85, i_a) & p_r(Y71, Y86) & p_r(Y86, i_a)) => ((Y84 = Y85) | (Y84 = Y86) | (Y85 = Y86)))))) => ((Y69 = Y70) | (Y69 = Y71) | (Y70 = Y71))))) & named(Z87) & p_r(Z87, X25) & p_r(Z87, Y26)) => (X25 = Y26)))).
tff(ax_6, axiom, p_s(i_b, i_a)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
