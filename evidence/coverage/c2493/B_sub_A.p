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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_s(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => ~(p_r(X3, Y4))))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) => (![Y7 : obj] : ~(p_s(X5, Y7) & (?[Y8 : obj, Y9 : obj] : (p_r(Y8, Y7) & ((Y8 = i_b)) & p_r(Y9, Y7) & ((Y9 = i_b)) & (Y8 != Y9)))))))).
tff(ax_4, axiom, (![X10 : obj, V11 : dat] : (dp_d(X10, V11) => (dt_integer(V11) | dt_string(V11))))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, Z32 : obj, W33 : dat] : ((named(X12) & named(Y13) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, X12) & (?[Y17 : obj, Y18 : obj] : (p_s(Y17, Y14) & ((Y17 = i_b)) & p_s(Y18, Y14) & ((Y18 = i_b)) & (Y17 != Y18))) & p_s(Y15, X12) & (?[Y19 : obj, Y20 : obj] : (p_s(Y19, Y15) & ((Y19 = i_b)) & p_s(Y20, Y15) & ((Y20 = i_b)) & (Y19 != Y20))) & p_s(Y16, X12) & (?[Y21 : obj, Y22 : obj] : (p_s(Y21, Y16) & ((Y21 = i_b)) & p_s(Y22, Y16) & ((Y22 = i_b)) & (Y21 != Y22)))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y13) & (?[Y26 : obj, Y27 : obj] : (p_s(Y26, Y23) & ((Y26 = i_b)) & p_s(Y27, Y23) & ((Y27 = i_b)) & (Y26 != Y27))) & p_s(Y24, Y13) & (?[Y28 : obj, Y29 : obj] : (p_s(Y28, Y24) & ((Y28 = i_b)) & p_s(Y29, Y24) & ((Y29 = i_b)) & (Y28 != Y29))) & p_s(Y25, Y13) & (?[Y30 : obj, Y31 : obj] : (p_s(Y30, Y25) & ((Y30 = i_b)) & p_s(Y31, Y25) & ((Y31 = i_b)) & (Y30 != Y31)))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & named(Z32) & p_s(Z32, X12) & p_s(Z32, Y13) & dp_d(X12, W33) & dp_d(Y13, W33)) => (X12 = Y13)))).
tff(ax_6, axiom, (![X34 : obj, Y35 : obj, Z52 : obj] : ((named(X34) & named(Y35) & (![Y36 : obj, Y37 : obj] : ((p_r(X34, Y36) & ((?[Y38 : obj] : (p_s(Y36, Y38) & $false)) & (![Y39 : obj, Y40 : obj] : ((p_s(Y36, Y39) & $false & p_s(Y36, Y40) & $false) => ((Y39 = Y40))))) & p_r(X34, Y37) & ((?[Y41 : obj] : (p_s(Y37, Y41) & $false)) & (![Y42 : obj, Y43 : obj] : ((p_s(Y37, Y42) & $false & p_s(Y37, Y43) & $false) => ((Y42 = Y43)))))) => ((Y36 = Y37)))) & (![Y44 : obj, Y45 : obj] : ((p_r(Y35, Y44) & ((?[Y46 : obj] : (p_s(Y44, Y46) & $false)) & (![Y47 : obj, Y48 : obj] : ((p_s(Y44, Y47) & $false & p_s(Y44, Y48) & $false) => ((Y47 = Y48))))) & p_r(Y35, Y45) & ((?[Y49 : obj] : (p_s(Y45, Y49) & $false)) & (![Y50 : obj, Y51 : obj] : ((p_s(Y45, Y50) & $false & p_s(Y45, Y51) & $false) => ((Y50 = Y51)))))) => ((Y44 = Y45)))) & named(Z52) & p_r(Z52, X34) & p_r(Z52, Y35)) => (X34 = Y35)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
