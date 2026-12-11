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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : (dp_d(X1, V2) <=> $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z9 : obj] : ((named(X3) & named(Y4) & (![V5 : dat, V6 : dat] : ((dp_d(X3, V5) & dt_string(V5) & dp_d(X3, V6) & dt_string(V6)) => ((V5 = V6)))) & (![V7 : dat, V8 : dat] : ((dp_d(Y4, V7) & dt_string(V7) & dp_d(Y4, V8) & dt_string(V8)) => ((V7 = V8)))) & named(Z9) & $true & $true) => (X3 = Y4)))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj, Z30 : obj, W31 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, X10) & (?[Y15 : obj, Y16 : obj] : (p_r(Y12, Y15) & p_s(Y15, i_a) & p_r(Y12, Y16) & p_s(Y16, i_a) & (Y15 != Y16))) & p_r(Y13, X10) & (?[Y17 : obj, Y18 : obj] : (p_r(Y13, Y17) & p_s(Y17, i_a) & p_r(Y13, Y18) & p_s(Y18, i_a) & (Y17 != Y18))) & p_r(Y14, X10) & (?[Y19 : obj, Y20 : obj] : (p_r(Y14, Y19) & p_s(Y19, i_a) & p_r(Y14, Y20) & p_s(Y20, i_a) & (Y19 != Y20)))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, Y11) & (?[Y24 : obj, Y25 : obj] : (p_r(Y21, Y24) & p_s(Y24, i_a) & p_r(Y21, Y25) & p_s(Y25, i_a) & (Y24 != Y25))) & p_r(Y22, Y11) & (?[Y26 : obj, Y27 : obj] : (p_r(Y22, Y26) & p_s(Y26, i_a) & p_r(Y22, Y27) & p_s(Y27, i_a) & (Y26 != Y27))) & p_r(Y23, Y11) & (?[Y28 : obj, Y29 : obj] : (p_r(Y23, Y28) & p_s(Y28, i_a) & p_r(Y23, Y29) & p_s(Y29, i_a) & (Y28 != Y29)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & named(Z30) & p_r(X10, Z30) & p_r(Y11, Z30) & dp_d(X10, W31) & dp_d(Y11, W31)) => (X10 = Y11)))).
tff(ax_4, axiom, (![X32 : obj, Y33 : obj, Z40 : obj, W41 : dat] : ((named(X32) & named(Y33) & (![V34 : dat, V35 : dat, V36 : dat] : ((dp_d(X32, V34) & (~(dt_integer(V34))) & dp_d(X32, V35) & (~(dt_integer(V35))) & dp_d(X32, V36) & (~(dt_integer(V36)))) => ((V34 = V35) | (V34 = V36) | (V35 = V36)))) & (![V37 : dat, V38 : dat, V39 : dat] : ((dp_d(Y33, V37) & (~(dt_integer(V37))) & dp_d(Y33, V38) & (~(dt_integer(V38))) & dp_d(Y33, V39) & (~(dt_integer(V39)))) => ((V37 = V38) | (V37 = V39) | (V38 = V39)))) & named(Z40) & p_r(X32, Z40) & p_r(Y33, Z40) & dp_d(X32, W41) & dp_d(Y33, W41)) => (X32 = Y33)))).
tff(ax_5, axiom, ((?[Y42 : obj] : (p_r(Y42, i_b) & $true)) & (![Y43 : obj, Y44 : obj] : ((p_r(Y43, i_b) & $true & p_r(Y44, i_b) & $true) => ((Y43 = Y44)))))).
tff(ax_6, axiom, $false).
