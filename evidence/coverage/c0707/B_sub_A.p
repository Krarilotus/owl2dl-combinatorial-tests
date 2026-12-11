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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (![Y3 : obj] : (p_r(Y3, Y2) => (![V4 : dat] : (dp_d(Y3, V4) => dt_def_dt(V4)))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj, Y7 : obj] : ((p_r(Y6, X5) & p_r(Y7, X5)) => (Y6 = Y7)))).
tff(ax_3, axiom, (![V8 : dat] : (dt_def_dt(V8) <=> ((dt_integer(V8) & dt_int_le0(V8)) | $true)))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z15 : obj, W16 : dat] : ((named(X9) & named(Y10) & (![Y11 : obj] : ($true => (![Y12 : obj] : ($false => $true)))) & (![Y13 : obj] : ($true => (![Y14 : obj] : ($false => $true)))) & named(Z15) & p_r(X9, Z15) & p_r(Y10, Z15) & dp_d(X9, W16) & dp_d(Y10, W16)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj, Z79 : obj, W80 : dat] : ((named(X17) & named(Y18) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y19, X17) & ((?[Y21 : obj, Y22 : obj] : (p_s(Y21, Y19) & p_s(i_b, Y21) & p_s(Y22, Y19) & p_s(i_b, Y22) & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y19) & p_s(i_b, Y23) & p_s(Y24, Y19) & p_s(i_b, Y24) & p_s(Y25, Y19) & p_s(i_b, Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & p_r(Y20, X17) & ((?[Y26 : obj, Y27 : obj] : (p_s(Y26, Y20) & p_s(i_b, Y26) & p_s(Y27, Y20) & p_s(i_b, Y27) & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y20) & p_s(i_b, Y28) & p_s(Y29, Y20) & p_s(i_b, Y29) & p_s(Y30, Y20) & p_s(i_b, Y30)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & (Y19 != Y20))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y31, X17) & ((?[Y34 : obj, Y35 : obj] : (p_s(Y34, Y31) & p_s(i_b, Y34) & p_s(Y35, Y31) & p_s(i_b, Y35) & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y36, Y31) & p_s(i_b, Y36) & p_s(Y37, Y31) & p_s(i_b, Y37) & p_s(Y38, Y31) & p_s(i_b, Y38)) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) & p_r(Y32, X17) & ((?[Y39 : obj, Y40 : obj] : (p_s(Y39, Y32) & p_s(i_b, Y39) & p_s(Y40, Y32) & p_s(i_b, Y40) & (Y39 != Y40))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_s(Y41, Y32) & p_s(i_b, Y41) & p_s(Y42, Y32) & p_s(i_b, Y42) & p_s(Y43, Y32) & p_s(i_b, Y43)) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43))))) & p_r(Y33, X17) & ((?[Y44 : obj, Y45 : obj] : (p_s(Y44, Y33) & p_s(i_b, Y44) & p_s(Y45, Y33) & p_s(i_b, Y45) & (Y44 != Y45))) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_s(Y46, Y33) & p_s(i_b, Y46) & p_s(Y47, Y33) & p_s(i_b, Y47) & p_s(Y48, Y33) & p_s(i_b, Y48)) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48)))))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & ((?[Y49 : obj, Y50 : obj] : (p_r(Y49, Y18) & ((?[Y51 : obj, Y52 : obj] : (p_s(Y51, Y49) & p_s(i_b, Y51) & p_s(Y52, Y49) & p_s(i_b, Y52) & (Y51 != Y52))) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_s(Y53, Y49) & p_s(i_b, Y53) & p_s(Y54, Y49) & p_s(i_b, Y54) & p_s(Y55, Y49) & p_s(i_b, Y55)) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55))))) & p_r(Y50, Y18) & ((?[Y56 : obj, Y57 : obj] : (p_s(Y56, Y50) & p_s(i_b, Y56) & p_s(Y57, Y50) & p_s(i_b, Y57) & (Y56 != Y57))) & (![Y58 : obj, Y59 : obj, Y60 : obj] : ((p_s(Y58, Y50) & p_s(i_b, Y58) & p_s(Y59, Y50) & p_s(i_b, Y59) & p_s(Y60, Y50) & p_s(i_b, Y60)) => ((Y58 = Y59) | (Y58 = Y60) | (Y59 = Y60))))) & (Y49 != Y50))) & (![Y61 : obj, Y62 : obj, Y63 : obj] : ((p_r(Y61, Y18) & ((?[Y64 : obj, Y65 : obj] : (p_s(Y64, Y61) & p_s(i_b, Y64) & p_s(Y65, Y61) & p_s(i_b, Y65) & (Y64 != Y65))) & (![Y66 : obj, Y67 : obj, Y68 : obj] : ((p_s(Y66, Y61) & p_s(i_b, Y66) & p_s(Y67, Y61) & p_s(i_b, Y67) & p_s(Y68, Y61) & p_s(i_b, Y68)) => ((Y66 = Y67) | (Y66 = Y68) | (Y67 = Y68))))) & p_r(Y62, Y18) & ((?[Y69 : obj, Y70 : obj] : (p_s(Y69, Y62) & p_s(i_b, Y69) & p_s(Y70, Y62) & p_s(i_b, Y70) & (Y69 != Y70))) & (![Y71 : obj, Y72 : obj, Y73 : obj] : ((p_s(Y71, Y62) & p_s(i_b, Y71) & p_s(Y72, Y62) & p_s(i_b, Y72) & p_s(Y73, Y62) & p_s(i_b, Y73)) => ((Y71 = Y72) | (Y71 = Y73) | (Y72 = Y73))))) & p_r(Y63, Y18) & ((?[Y74 : obj, Y75 : obj] : (p_s(Y74, Y63) & p_s(i_b, Y74) & p_s(Y75, Y63) & p_s(i_b, Y75) & (Y74 != Y75))) & (![Y76 : obj, Y77 : obj, Y78 : obj] : ((p_s(Y76, Y63) & p_s(i_b, Y76) & p_s(Y77, Y63) & p_s(i_b, Y77) & p_s(Y78, Y63) & p_s(i_b, Y78)) => ((Y76 = Y77) | (Y76 = Y78) | (Y77 = Y78)))))) => ((Y61 = Y62) | (Y61 = Y63) | (Y62 = Y63))))) & named(Z79) & p_s(X17, Z79) & p_s(Y18, Z79) & dp_d(X17, W80) & dp_d(Y18, W80)) => (X17 = Y18)))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
