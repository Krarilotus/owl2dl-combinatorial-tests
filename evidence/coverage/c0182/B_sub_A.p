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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (?[Y3 : obj, Y4 : obj] : (p_r(Y2, Y3) & (![V5 : dat, V6 : dat] : ((dp_d(Y3, V5) & dt_integer(V5) & dp_d(Y3, V6) & dt_integer(V6)) => ((V5 = V6)))) & p_r(Y2, Y4) & (![V7 : dat, V8 : dat] : ((dp_d(Y4, V7) & dt_integer(V7) & dp_d(Y4, V8) & dt_integer(V8)) => ((V7 = V8)))) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : (p_r(X9, Y10) => (p_r(Y10, i_b) | ((Y10 = i_a)))))).
tff(ax_3, axiom, (![X11 : obj] : ~(p_s(X11, X11)))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj, Z22 : obj, W23 : dat] : ((named(X12) & named(Y13) & (![Y14 : obj, Y15 : obj] : ((p_s(Y14, X12) & (![Y16 : obj] : ~(p_s(Y14, Y16) & p_r(Y16, Y16))) & p_s(Y15, X12) & (![Y17 : obj] : ~(p_s(Y15, Y17) & p_r(Y17, Y17)))) => ((Y14 = Y15)))) & (![Y18 : obj, Y19 : obj] : ((p_s(Y18, Y13) & (![Y20 : obj] : ~(p_s(Y18, Y20) & p_r(Y20, Y20))) & p_s(Y19, Y13) & (![Y21 : obj] : ~(p_s(Y19, Y21) & p_r(Y21, Y21)))) => ((Y18 = Y19)))) & named(Z22) & p_r(Z22, X12) & p_r(Z22, Y13) & dp_d(X12, W23) & dp_d(Y13, W23)) => (X12 = Y13)))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj, Z86 : obj, W87 : dat] : ((named(X24) & named(Y25) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y26, X24) & ((?[Y28 : obj, Y29 : obj] : (p_r(Y26, Y28) & $false & p_r(Y26, Y29) & $false & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y26, Y30) & $false & p_r(Y26, Y31) & $false & p_r(Y26, Y32) & $false) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & p_r(Y27, X24) & ((?[Y33 : obj, Y34 : obj] : (p_r(Y27, Y33) & $false & p_r(Y27, Y34) & $false & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y27, Y35) & $false & p_r(Y27, Y36) & $false & p_r(Y27, Y37) & $false) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & (Y26 != Y27))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y38, X24) & ((?[Y41 : obj, Y42 : obj] : (p_r(Y38, Y41) & $false & p_r(Y38, Y42) & $false & (Y41 != Y42))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y38, Y43) & $false & p_r(Y38, Y44) & $false & p_r(Y38, Y45) & $false) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45))))) & p_r(Y39, X24) & ((?[Y46 : obj, Y47 : obj] : (p_r(Y39, Y46) & $false & p_r(Y39, Y47) & $false & (Y46 != Y47))) & (![Y48 : obj, Y49 : obj, Y50 : obj] : ((p_r(Y39, Y48) & $false & p_r(Y39, Y49) & $false & p_r(Y39, Y50) & $false) => ((Y48 = Y49) | (Y48 = Y50) | (Y49 = Y50))))) & p_r(Y40, X24) & ((?[Y51 : obj, Y52 : obj] : (p_r(Y40, Y51) & $false & p_r(Y40, Y52) & $false & (Y51 != Y52))) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_r(Y40, Y53) & $false & p_r(Y40, Y54) & $false & p_r(Y40, Y55) & $false) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55)))))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & ((?[Y56 : obj, Y57 : obj] : (p_r(Y56, Y25) & ((?[Y58 : obj, Y59 : obj] : (p_r(Y56, Y58) & $false & p_r(Y56, Y59) & $false & (Y58 != Y59))) & (![Y60 : obj, Y61 : obj, Y62 : obj] : ((p_r(Y56, Y60) & $false & p_r(Y56, Y61) & $false & p_r(Y56, Y62) & $false) => ((Y60 = Y61) | (Y60 = Y62) | (Y61 = Y62))))) & p_r(Y57, Y25) & ((?[Y63 : obj, Y64 : obj] : (p_r(Y57, Y63) & $false & p_r(Y57, Y64) & $false & (Y63 != Y64))) & (![Y65 : obj, Y66 : obj, Y67 : obj] : ((p_r(Y57, Y65) & $false & p_r(Y57, Y66) & $false & p_r(Y57, Y67) & $false) => ((Y65 = Y66) | (Y65 = Y67) | (Y66 = Y67))))) & (Y56 != Y57))) & (![Y68 : obj, Y69 : obj, Y70 : obj] : ((p_r(Y68, Y25) & ((?[Y71 : obj, Y72 : obj] : (p_r(Y68, Y71) & $false & p_r(Y68, Y72) & $false & (Y71 != Y72))) & (![Y73 : obj, Y74 : obj, Y75 : obj] : ((p_r(Y68, Y73) & $false & p_r(Y68, Y74) & $false & p_r(Y68, Y75) & $false) => ((Y73 = Y74) | (Y73 = Y75) | (Y74 = Y75))))) & p_r(Y69, Y25) & ((?[Y76 : obj, Y77 : obj] : (p_r(Y69, Y76) & $false & p_r(Y69, Y77) & $false & (Y76 != Y77))) & (![Y78 : obj, Y79 : obj, Y80 : obj] : ((p_r(Y69, Y78) & $false & p_r(Y69, Y79) & $false & p_r(Y69, Y80) & $false) => ((Y78 = Y79) | (Y78 = Y80) | (Y79 = Y80))))) & p_r(Y70, Y25) & ((?[Y81 : obj, Y82 : obj] : (p_r(Y70, Y81) & $false & p_r(Y70, Y82) & $false & (Y81 != Y82))) & (![Y83 : obj, Y84 : obj, Y85 : obj] : ((p_r(Y70, Y83) & $false & p_r(Y70, Y84) & $false & p_r(Y70, Y85) & $false) => ((Y83 = Y84) | (Y83 = Y85) | (Y84 = Y85)))))) => ((Y68 = Y69) | (Y68 = Y70) | (Y69 = Y70))))) & named(Z86) & p_r(X24, Z86) & p_r(Y25, Z86) & dp_d(X24, W87) & dp_d(Y25, W87)) => (X24 = Y25)))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
