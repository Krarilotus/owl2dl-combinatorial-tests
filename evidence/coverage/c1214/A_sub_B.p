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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z5 : obj] : (($true & $true) => $true))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : (dp_d(X6, V7) => $true))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => (![Y10 : obj] : ~(p_s(Y10, X8) & (?[V11 : dat] : (dp_d(Y10, V11) & (dt_integer(V11) & dt_int_le0(V11))))))))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, Z74 : obj, W75 : dat] : ((named(X12) & named(Y13) & ((?[Y14 : obj, Y15 : obj] : (p_r(X12, Y14) & ((?[Y16 : obj, Y17 : obj] : (p_s(Y16, Y14) & $false & p_s(Y17, Y14) & $false & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y18, Y14) & $false & p_s(Y19, Y14) & $false & p_s(Y20, Y14) & $false) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & p_r(X12, Y15) & ((?[Y21 : obj, Y22 : obj] : (p_s(Y21, Y15) & $false & p_s(Y22, Y15) & $false & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y15) & $false & p_s(Y24, Y15) & $false & p_s(Y25, Y15) & $false) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & (Y14 != Y15))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(X12, Y26) & ((?[Y29 : obj, Y30 : obj] : (p_s(Y29, Y26) & $false & p_s(Y30, Y26) & $false & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y31, Y26) & $false & p_s(Y32, Y26) & $false & p_s(Y33, Y26) & $false) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_r(X12, Y27) & ((?[Y34 : obj, Y35 : obj] : (p_s(Y34, Y27) & $false & p_s(Y35, Y27) & $false & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y36, Y27) & $false & p_s(Y37, Y27) & $false & p_s(Y38, Y27) & $false) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) & p_r(X12, Y28) & ((?[Y39 : obj, Y40 : obj] : (p_s(Y39, Y28) & $false & p_s(Y40, Y28) & $false & (Y39 != Y40))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_s(Y41, Y28) & $false & p_s(Y42, Y28) & $false & p_s(Y43, Y28) & $false) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43)))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & ((?[Y44 : obj, Y45 : obj] : (p_r(Y13, Y44) & ((?[Y46 : obj, Y47 : obj] : (p_s(Y46, Y44) & $false & p_s(Y47, Y44) & $false & (Y46 != Y47))) & (![Y48 : obj, Y49 : obj, Y50 : obj] : ((p_s(Y48, Y44) & $false & p_s(Y49, Y44) & $false & p_s(Y50, Y44) & $false) => ((Y48 = Y49) | (Y48 = Y50) | (Y49 = Y50))))) & p_r(Y13, Y45) & ((?[Y51 : obj, Y52 : obj] : (p_s(Y51, Y45) & $false & p_s(Y52, Y45) & $false & (Y51 != Y52))) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_s(Y53, Y45) & $false & p_s(Y54, Y45) & $false & p_s(Y55, Y45) & $false) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55))))) & (Y44 != Y45))) & (![Y56 : obj, Y57 : obj, Y58 : obj] : ((p_r(Y13, Y56) & ((?[Y59 : obj, Y60 : obj] : (p_s(Y59, Y56) & $false & p_s(Y60, Y56) & $false & (Y59 != Y60))) & (![Y61 : obj, Y62 : obj, Y63 : obj] : ((p_s(Y61, Y56) & $false & p_s(Y62, Y56) & $false & p_s(Y63, Y56) & $false) => ((Y61 = Y62) | (Y61 = Y63) | (Y62 = Y63))))) & p_r(Y13, Y57) & ((?[Y64 : obj, Y65 : obj] : (p_s(Y64, Y57) & $false & p_s(Y65, Y57) & $false & (Y64 != Y65))) & (![Y66 : obj, Y67 : obj, Y68 : obj] : ((p_s(Y66, Y57) & $false & p_s(Y67, Y57) & $false & p_s(Y68, Y57) & $false) => ((Y66 = Y67) | (Y66 = Y68) | (Y67 = Y68))))) & p_r(Y13, Y58) & ((?[Y69 : obj, Y70 : obj] : (p_s(Y69, Y58) & $false & p_s(Y70, Y58) & $false & (Y69 != Y70))) & (![Y71 : obj, Y72 : obj, Y73 : obj] : ((p_s(Y71, Y58) & $false & p_s(Y72, Y58) & $false & p_s(Y73, Y58) & $false) => ((Y71 = Y72) | (Y71 = Y73) | (Y72 = Y73)))))) => ((Y56 = Y57) | (Y56 = Y58) | (Y57 = Y58))))) & named(Z74) & p_s(X12, Z74) & p_s(Y13, Z74) & dp_d(X12, W75) & dp_d(Y13, W75)) => (X12 = Y13)))).
tff(ax_6, axiom, (![X76 : obj, Y77 : obj, Z82 : obj, W83 : dat] : ((named(X76) & named(Y77) & ($true & (![Y78 : obj] : ~(p_r(Y78, X76) & (![Y79 : obj] : ~(p_r(Y79, Y78) & p_r(Y79, i_b)))))) & ($true & (![Y80 : obj] : ~(p_r(Y80, Y77) & (![Y81 : obj] : ~(p_r(Y81, Y80) & p_r(Y81, i_b)))))) & named(Z82) & $true & $true & dp_d(X76, W83) & dp_d(Y77, W83)) => (X76 = Y77)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
