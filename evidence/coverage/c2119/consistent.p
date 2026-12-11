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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Y3 : obj] : ((p_r(Y2, X1) & p_r(Y3, X1)) => (Y2 = Y3)))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) => (?[Y6 : obj] : ($true & (?[Y7 : obj, Y8 : obj] : (p_r(Y7, Y6) & p_r(i_b, Y7) & p_r(Y8, Y6) & p_r(i_b, Y8) & (Y7 != Y8)))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj, Z15 : obj, W16 : dat] : ((named(X9) & named(Y10) & (![Y11 : obj] : ~(p_s(Y11, X9) & ($true & (![Y12 : obj] : ~(p_s(Y12, Y11) & $true))))) & (![Y13 : obj] : ~(p_s(Y13, Y10) & ($true & (![Y14 : obj] : ~(p_s(Y14, Y13) & $true))))) & named(Z15) & p_r(X9, Z15) & p_r(Y10, Z15) & dp_d(X9, W16) & dp_d(Y10, W16)) => (X9 = Y10)))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj, Z55 : obj, W56 : dat] : ((named(X17) & named(Y18) & ((?[Y19 : obj] : (p_s(Y19, X17) & ((?[Y20 : obj, Y21 : obj] : (p_r(Y20, Y19) & dp_d(Y20, lit_int_1) & p_r(Y21, Y19) & dp_d(Y21, lit_int_1) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y22, Y19) & dp_d(Y22, lit_int_1) & p_r(Y23, Y19) & dp_d(Y23, lit_int_1) & p_r(Y24, Y19) & dp_d(Y24, lit_int_1)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))))) & (![Y25 : obj, Y26 : obj] : ((p_s(Y25, X17) & ((?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y25) & dp_d(Y27, lit_int_1) & p_r(Y28, Y25) & dp_d(Y28, lit_int_1) & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y29, Y25) & dp_d(Y29, lit_int_1) & p_r(Y30, Y25) & dp_d(Y30, lit_int_1) & p_r(Y31, Y25) & dp_d(Y31, lit_int_1)) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) & p_s(Y26, X17) & ((?[Y32 : obj, Y33 : obj] : (p_r(Y32, Y26) & dp_d(Y32, lit_int_1) & p_r(Y33, Y26) & dp_d(Y33, lit_int_1) & (Y32 != Y33))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y34, Y26) & dp_d(Y34, lit_int_1) & p_r(Y35, Y26) & dp_d(Y35, lit_int_1) & p_r(Y36, Y26) & dp_d(Y36, lit_int_1)) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))))) => ((Y25 = Y26))))) & ((?[Y37 : obj] : (p_s(Y37, Y18) & ((?[Y38 : obj, Y39 : obj] : (p_r(Y38, Y37) & dp_d(Y38, lit_int_1) & p_r(Y39, Y37) & dp_d(Y39, lit_int_1) & (Y38 != Y39))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y40, Y37) & dp_d(Y40, lit_int_1) & p_r(Y41, Y37) & dp_d(Y41, lit_int_1) & p_r(Y42, Y37) & dp_d(Y42, lit_int_1)) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))))) & (![Y43 : obj, Y44 : obj] : ((p_s(Y43, Y18) & ((?[Y45 : obj, Y46 : obj] : (p_r(Y45, Y43) & dp_d(Y45, lit_int_1) & p_r(Y46, Y43) & dp_d(Y46, lit_int_1) & (Y45 != Y46))) & (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_r(Y47, Y43) & dp_d(Y47, lit_int_1) & p_r(Y48, Y43) & dp_d(Y48, lit_int_1) & p_r(Y49, Y43) & dp_d(Y49, lit_int_1)) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49))))) & p_s(Y44, Y18) & ((?[Y50 : obj, Y51 : obj] : (p_r(Y50, Y44) & dp_d(Y50, lit_int_1) & p_r(Y51, Y44) & dp_d(Y51, lit_int_1) & (Y50 != Y51))) & (![Y52 : obj, Y53 : obj, Y54 : obj] : ((p_r(Y52, Y44) & dp_d(Y52, lit_int_1) & p_r(Y53, Y44) & dp_d(Y53, lit_int_1) & p_r(Y54, Y44) & dp_d(Y54, lit_int_1)) => ((Y52 = Y53) | (Y52 = Y54) | (Y53 = Y54)))))) => ((Y43 = Y44))))) & named(Z55) & p_r(Z55, X17) & p_r(Z55, Y18) & dp_d(X17, W56) & dp_d(Y18, W56)) => (X17 = Y18)))).
tff(ax_5, axiom, (![X57 : obj, Y58 : obj, Z63 : obj, W64 : dat] : ((named(X57) & named(Y58) & (![Y59 : obj] : (p_r(Y59, X57) => (![V60 : dat] : (dp_d(Y59, V60) => ((V60 = lit_int_0) | (V60 = lit_int_1)))))) & (![Y61 : obj] : (p_r(Y61, Y58) => (![V62 : dat] : (dp_d(Y61, V62) => ((V62 = lit_int_0) | (V62 = lit_int_1)))))) & named(Z63) & p_s(X57, Z63) & p_s(Y58, Z63) & dp_d(X57, W64) & dp_d(Y58, W64)) => (X57 = Y58)))).
tff(ax_6, axiom, $false).
