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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true <=> $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => ((?[Y5 : obj, Y6 : obj] : (p_s(Y5, X3) & ((?[Y7 : obj, Y8 : obj] : (p_s(Y7, Y5) & p_r(Y7, Y7) & p_s(Y8, Y5) & p_r(Y8, Y8) & (Y7 != Y8))) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_s(Y9, Y5) & p_r(Y9, Y9) & p_s(Y10, Y5) & p_r(Y10, Y10) & p_s(Y11, Y5) & p_r(Y11, Y11)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))) & p_s(Y6, X3) & ((?[Y12 : obj, Y13 : obj] : (p_s(Y12, Y6) & p_r(Y12, Y12) & p_s(Y13, Y6) & p_r(Y13, Y13) & (Y12 != Y13))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, Y6) & p_r(Y14, Y14) & p_s(Y15, Y6) & p_r(Y15, Y15) & p_s(Y16, Y6) & p_r(Y16, Y16)) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & (Y5 != Y6))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y17, X3) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y20, Y17) & p_r(Y20, Y20) & p_s(Y21, Y17) & p_r(Y21, Y21) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y22, Y17) & p_r(Y22, Y22) & p_s(Y23, Y17) & p_r(Y23, Y23) & p_s(Y24, Y17) & p_r(Y24, Y24)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & p_s(Y18, X3) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y25, Y18) & p_r(Y25, Y25) & p_s(Y26, Y18) & p_r(Y26, Y26) & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, Y18) & p_r(Y27, Y27) & p_s(Y28, Y18) & p_r(Y28, Y28) & p_s(Y29, Y18) & p_r(Y29, Y29)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & p_s(Y19, X3) & ((?[Y30 : obj, Y31 : obj] : (p_s(Y30, Y19) & p_r(Y30, Y30) & p_s(Y31, Y19) & p_r(Y31, Y31) & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y32, Y19) & p_r(Y32, Y32) & p_s(Y33, Y19) & p_r(Y33, Y33) & p_s(Y34, Y19) & p_r(Y34, Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
tff(ax_3, axiom, (![X35 : obj, Y36 : obj] : (p_r(Y36, X35) => ~(p_r(X35, Y36))))).
tff(ax_4, axiom, (![X37 : obj, V38 : dat] : (dp_d(X37, V38) => $true))).
tff(ax_5, axiom, (![X39 : obj, V40 : dat] : ($false => ((?[Y41 : obj] : (p_r(Y41, X39) & ((?[Y42 : obj, Y43 : obj] : (p_s(Y41, Y42) & $false & p_s(Y41, Y43) & $false & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_s(Y41, Y44) & $false & p_s(Y41, Y45) & $false & p_s(Y41, Y46) & $false) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))))) & (![Y47 : obj, Y48 : obj] : ((p_r(Y47, X39) & ((?[Y49 : obj, Y50 : obj] : (p_s(Y47, Y49) & $false & p_s(Y47, Y50) & $false & (Y49 != Y50))) & (![Y51 : obj, Y52 : obj, Y53 : obj] : ((p_s(Y47, Y51) & $false & p_s(Y47, Y52) & $false & p_s(Y47, Y53) & $false) => ((Y51 = Y52) | (Y51 = Y53) | (Y52 = Y53))))) & p_r(Y48, X39) & ((?[Y54 : obj, Y55 : obj] : (p_s(Y48, Y54) & $false & p_s(Y48, Y55) & $false & (Y54 != Y55))) & (![Y56 : obj, Y57 : obj, Y58 : obj] : ((p_s(Y48, Y56) & $false & p_s(Y48, Y57) & $false & p_s(Y48, Y58) & $false) => ((Y56 = Y57) | (Y56 = Y58) | (Y57 = Y58)))))) => ((Y47 = Y48)))))))).
tff(ax_6, axiom, (![X59 : obj, Y60 : obj, Z63 : obj] : ((named(X59) & named(Y60) & (?[Y61 : obj] : (p_r(X59, Y61) & $true)) & (?[Y62 : obj] : (p_r(Y60, Y62) & $true)) & named(Z63) & p_r(Z63, X59) & p_r(Z63, Y60)) => (X59 = Y60)))).
