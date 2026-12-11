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
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => ((?[Y5 : obj, Y6 : obj] : (p_s(X3, Y5) & ((?[Y7 : obj, Y8 : obj] : (p_r(Y5, Y7) & p_s(i_a, Y7) & p_r(Y5, Y8) & p_s(i_a, Y8) & (Y7 != Y8))) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y5, Y9) & p_s(i_a, Y9) & p_r(Y5, Y10) & p_s(i_a, Y10) & p_r(Y5, Y11) & p_s(i_a, Y11)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))) & p_s(X3, Y6) & ((?[Y12 : obj, Y13 : obj] : (p_r(Y6, Y12) & p_s(i_a, Y12) & p_r(Y6, Y13) & p_s(i_a, Y13) & (Y12 != Y13))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y6, Y14) & p_s(i_a, Y14) & p_r(Y6, Y15) & p_s(i_a, Y15) & p_r(Y6, Y16) & p_s(i_a, Y16)) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & (Y5 != Y6))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(X3, Y17) & ((?[Y20 : obj, Y21 : obj] : (p_r(Y17, Y20) & p_s(i_a, Y20) & p_r(Y17, Y21) & p_s(i_a, Y21) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y17, Y22) & p_s(i_a, Y22) & p_r(Y17, Y23) & p_s(i_a, Y23) & p_r(Y17, Y24) & p_s(i_a, Y24)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & p_s(X3, Y18) & ((?[Y25 : obj, Y26 : obj] : (p_r(Y18, Y25) & p_s(i_a, Y25) & p_r(Y18, Y26) & p_s(i_a, Y26) & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y18, Y27) & p_s(i_a, Y27) & p_r(Y18, Y28) & p_s(i_a, Y28) & p_r(Y18, Y29) & p_s(i_a, Y29)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & p_s(X3, Y19) & ((?[Y30 : obj, Y31 : obj] : (p_r(Y19, Y30) & p_s(i_a, Y30) & p_r(Y19, Y31) & p_s(i_a, Y31) & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y19, Y32) & p_s(i_a, Y32) & p_r(Y19, Y33) & p_s(i_a, Y33) & p_r(Y19, Y34) & p_s(i_a, Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
tff(ax_3, axiom, (![X35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y36, X35) & p_r(Y37, X35)) => (Y36 = Y37)))).
tff(ax_4, axiom, (![X38 : obj, Y39 : obj, Z44 : obj] : ((named(X38) & named(Y39) & (?[Y40 : obj] : (p_r(Y40, X38) & (![Y41 : obj] : ~(p_r(Y40, Y41) & c_B(Y41))))) & (?[Y42 : obj] : (p_r(Y42, Y39) & (![Y43 : obj] : ~(p_r(Y42, Y43) & c_B(Y43))))) & named(Z44) & p_s(Z44, X38) & p_s(Z44, Y39)) => (X38 = Y39)))).
tff(ax_5, axiom, (![X45 : obj, Y46 : obj, Z65 : obj, W66 : dat] : ((named(X45) & named(Y46) & (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_r(Y47, X45) & (![Y50 : obj, Y51 : obj] : ((p_s(Y50, Y47) & p_r(Y50, Y50) & p_s(Y51, Y47) & p_r(Y51, Y51)) => ((Y50 = Y51)))) & p_r(Y48, X45) & (![Y52 : obj, Y53 : obj] : ((p_s(Y52, Y48) & p_r(Y52, Y52) & p_s(Y53, Y48) & p_r(Y53, Y53)) => ((Y52 = Y53)))) & p_r(Y49, X45) & (![Y54 : obj, Y55 : obj] : ((p_s(Y54, Y49) & p_r(Y54, Y54) & p_s(Y55, Y49) & p_r(Y55, Y55)) => ((Y54 = Y55))))) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49)))) & (![Y56 : obj, Y57 : obj, Y58 : obj] : ((p_r(Y56, Y46) & (![Y59 : obj, Y60 : obj] : ((p_s(Y59, Y56) & p_r(Y59, Y59) & p_s(Y60, Y56) & p_r(Y60, Y60)) => ((Y59 = Y60)))) & p_r(Y57, Y46) & (![Y61 : obj, Y62 : obj] : ((p_s(Y61, Y57) & p_r(Y61, Y61) & p_s(Y62, Y57) & p_r(Y62, Y62)) => ((Y61 = Y62)))) & p_r(Y58, Y46) & (![Y63 : obj, Y64 : obj] : ((p_s(Y63, Y58) & p_r(Y63, Y63) & p_s(Y64, Y58) & p_r(Y64, Y64)) => ((Y63 = Y64))))) => ((Y56 = Y57) | (Y56 = Y58) | (Y57 = Y58)))) & named(Z65) & p_r(X45, Z65) & p_r(Y46, Z65) & dp_d(X45, W66) & dp_d(Y46, W66)) => (X45 = Y46)))).
tff(ax_6, axiom, (i_a != i_b)).
