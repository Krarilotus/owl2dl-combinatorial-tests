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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => ((?[Y5 : obj] : (p_r(X3, Y5) & (?[Y6 : obj, Y7 : obj] : (p_s(Y5, Y6) & p_s(Y6, i_b) & p_s(Y5, Y7) & p_s(Y7, i_b) & (Y6 != Y7))))) & (![Y8 : obj, Y9 : obj] : ((p_r(X3, Y8) & (?[Y10 : obj, Y11 : obj] : (p_s(Y8, Y10) & p_s(Y10, i_b) & p_s(Y8, Y11) & p_s(Y11, i_b) & (Y10 != Y11))) & p_r(X3, Y9) & (?[Y12 : obj, Y13 : obj] : (p_s(Y9, Y12) & p_s(Y12, i_b) & p_s(Y9, Y13) & p_s(Y13, i_b) & (Y12 != Y13)))) => ((Y8 = Y9)))))))).
tff(ax_3, axiom, (![X14 : obj, Y15 : obj] : ($true => (p_s(i_a, X14) & $false)))).
tff(ax_4, axiom, (![X16 : obj, Y17 : obj] : (p_r(Y17, X16) => p_r(X16, Y17)))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, Z28 : obj] : ((named(X18) & named(Y19) & (![Y20 : obj, Y21 : obj] : ((p_s(X18, Y20) & (![Y22 : obj] : (p_r(Y20, Y22) => c_B(Y22))) & p_s(X18, Y21) & (![Y23 : obj] : (p_r(Y21, Y23) => c_B(Y23)))) => ((Y20 = Y21)))) & (![Y24 : obj, Y25 : obj] : ((p_s(Y19, Y24) & (![Y26 : obj] : (p_r(Y24, Y26) => c_B(Y26))) & p_s(Y19, Y25) & (![Y27 : obj] : (p_r(Y25, Y27) => c_B(Y27)))) => ((Y24 = Y25)))) & named(Z28) & $true & $true) => (X18 = Y19)))).
tff(ax_6, axiom, (![X29 : obj, Y30 : obj, Z43 : obj, W44 : dat] : ((named(X29) & named(Y30) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y31, X29) & (![V34 : dat] : ($false => (dt_integer(V34) & dt_int_le0(V34)))) & p_r(Y32, X29) & (![V35 : dat] : ($false => (dt_integer(V35) & dt_int_le0(V35)))) & p_r(Y33, X29) & (![V36 : dat] : ($false => (dt_integer(V36) & dt_int_le0(V36))))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_r(Y37, Y30) & (![V40 : dat] : ($false => (dt_integer(V40) & dt_int_le0(V40)))) & p_r(Y38, Y30) & (![V41 : dat] : ($false => (dt_integer(V41) & dt_int_le0(V41)))) & p_r(Y39, Y30) & (![V42 : dat] : ($false => (dt_integer(V42) & dt_int_le0(V42))))) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39)))) & named(Z43) & p_s(X29, Z43) & p_s(Y30, Z43) & dp_d(X29, W44) & dp_d(Y30, W44)) => (X29 = Y30)))).
