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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => p_r(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => ~(p_r(X5, Y6))))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat] : (dp_d(X7, V8) => (((V8 = lit_int_0)) | dt_integer(V8))))).
tff(ax_5, axiom, (![X9 : obj, Y10 : obj, Z41 : obj] : ((named(X9) & named(Y10) & ((?[Y11 : obj, Y12 : obj] : (p_s(X9, Y11) & (?[Y13 : obj, Y14 : obj] : (p_r(Y11, Y13) & c_B(Y13) & p_r(Y11, Y14) & c_B(Y14) & (Y13 != Y14))) & p_s(X9, Y12) & (?[Y15 : obj, Y16 : obj] : (p_r(Y12, Y15) & c_B(Y15) & p_r(Y12, Y16) & c_B(Y16) & (Y15 != Y16))) & (Y11 != Y12))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(X9, Y17) & (?[Y20 : obj, Y21 : obj] : (p_r(Y17, Y20) & c_B(Y20) & p_r(Y17, Y21) & c_B(Y21) & (Y20 != Y21))) & p_s(X9, Y18) & (?[Y22 : obj, Y23 : obj] : (p_r(Y18, Y22) & c_B(Y22) & p_r(Y18, Y23) & c_B(Y23) & (Y22 != Y23))) & p_s(X9, Y19) & (?[Y24 : obj, Y25 : obj] : (p_r(Y19, Y24) & c_B(Y24) & p_r(Y19, Y25) & c_B(Y25) & (Y24 != Y25)))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & ((?[Y26 : obj, Y27 : obj] : (p_s(Y10, Y26) & (?[Y28 : obj, Y29 : obj] : (p_r(Y26, Y28) & c_B(Y28) & p_r(Y26, Y29) & c_B(Y29) & (Y28 != Y29))) & p_s(Y10, Y27) & (?[Y30 : obj, Y31 : obj] : (p_r(Y27, Y30) & c_B(Y30) & p_r(Y27, Y31) & c_B(Y31) & (Y30 != Y31))) & (Y26 != Y27))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y10, Y32) & (?[Y35 : obj, Y36 : obj] : (p_r(Y32, Y35) & c_B(Y35) & p_r(Y32, Y36) & c_B(Y36) & (Y35 != Y36))) & p_s(Y10, Y33) & (?[Y37 : obj, Y38 : obj] : (p_r(Y33, Y37) & c_B(Y37) & p_r(Y33, Y38) & c_B(Y38) & (Y37 != Y38))) & p_s(Y10, Y34) & (?[Y39 : obj, Y40 : obj] : (p_r(Y34, Y39) & c_B(Y39) & p_r(Y34, Y40) & c_B(Y40) & (Y39 != Y40)))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) & named(Z41) & p_s(Z41, X9) & p_s(Z41, Y10)) => (X9 = Y10)))).
tff(ax_6, axiom, (![X42 : obj, Y43 : obj, Z56 : obj, W57 : dat] : ((named(X42) & named(Y43) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_s(Y44, X42) & ($true & (![Y47 : obj] : ~(p_r(Y44, Y47) & $true))) & p_s(Y45, X42) & ($true & (![Y48 : obj] : ~(p_r(Y45, Y48) & $true))) & p_s(Y46, X42) & ($true & (![Y49 : obj] : ~(p_r(Y46, Y49) & $true)))) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46)))) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_s(Y50, Y43) & ($true & (![Y53 : obj] : ~(p_r(Y50, Y53) & $true))) & p_s(Y51, Y43) & ($true & (![Y54 : obj] : ~(p_r(Y51, Y54) & $true))) & p_s(Y52, Y43) & ($true & (![Y55 : obj] : ~(p_r(Y52, Y55) & $true)))) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52)))) & named(Z56) & p_s(X42, Z56) & p_s(Y43, Z56) & dp_d(X42, W57) & dp_d(Y43, W57)) => (X42 = Y43)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
