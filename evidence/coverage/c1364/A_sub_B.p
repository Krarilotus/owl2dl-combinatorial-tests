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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => ~(p_r(Y2, X1))))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : (dp_d(X3, V4) => $true))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z15 : obj] : ((named(X5) & named(Y6) & ($true & (![Y7 : obj] : ~(p_r(X5, Y7) & ((?[Y8 : obj] : (p_r(Y8, Y7) & $true)) & (![Y9 : obj, Y10 : obj] : ((p_r(Y9, Y7) & $true & p_r(Y10, Y7) & $true) => ((Y9 = Y10)))))))) & ($true & (![Y11 : obj] : ~(p_r(Y6, Y11) & ((?[Y12 : obj] : (p_r(Y12, Y11) & $true)) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, Y11) & $true & p_r(Y14, Y11) & $true) => ((Y13 = Y14)))))))) & named(Z15) & p_r(X5, Z15) & p_r(Y6, Z15)) => (X5 = Y6)))).
tff(ax_4, axiom, (![X16 : obj, Y17 : obj, W22 : dat] : ((named(X16) & named(Y17) & (![Y18 : obj] : ($true => ($true & (![Y19 : obj] : ~(p_r(Y19, Y18) & $true))))) & (![Y20 : obj] : ($true => ($true & (![Y21 : obj] : ~(p_r(Y21, Y20) & $true))))) & dp_d(X16, W22) & dp_d(Y17, W22)) => (X16 = Y17)))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, Z61 : obj] : ((named(X23) & named(Y24) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(X23, Y25) & ((?[V28 : dat, V29 : dat] : (dp_d(Y25, V28) & ((V28 = lit_int_0)) & dp_d(Y25, V29) & ((V29 = lit_int_0)) & (V28 != V29))) & (![V30 : dat, V31 : dat, V32 : dat] : ((dp_d(Y25, V30) & ((V30 = lit_int_0)) & dp_d(Y25, V31) & ((V31 = lit_int_0)) & dp_d(Y25, V32) & ((V32 = lit_int_0))) => ((V30 = V31) | (V30 = V32) | (V31 = V32))))) & p_s(X23, Y26) & ((?[V33 : dat, V34 : dat] : (dp_d(Y26, V33) & ((V33 = lit_int_0)) & dp_d(Y26, V34) & ((V34 = lit_int_0)) & (V33 != V34))) & (![V35 : dat, V36 : dat, V37 : dat] : ((dp_d(Y26, V35) & ((V35 = lit_int_0)) & dp_d(Y26, V36) & ((V36 = lit_int_0)) & dp_d(Y26, V37) & ((V37 = lit_int_0))) => ((V35 = V36) | (V35 = V37) | (V36 = V37))))) & p_s(X23, Y27) & ((?[V38 : dat, V39 : dat] : (dp_d(Y27, V38) & ((V38 = lit_int_0)) & dp_d(Y27, V39) & ((V39 = lit_int_0)) & (V38 != V39))) & (![V40 : dat, V41 : dat, V42 : dat] : ((dp_d(Y27, V40) & ((V40 = lit_int_0)) & dp_d(Y27, V41) & ((V41 = lit_int_0)) & dp_d(Y27, V42) & ((V42 = lit_int_0))) => ((V40 = V41) | (V40 = V42) | (V41 = V42)))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_s(Y24, Y43) & ((?[V46 : dat, V47 : dat] : (dp_d(Y43, V46) & ((V46 = lit_int_0)) & dp_d(Y43, V47) & ((V47 = lit_int_0)) & (V46 != V47))) & (![V48 : dat, V49 : dat, V50 : dat] : ((dp_d(Y43, V48) & ((V48 = lit_int_0)) & dp_d(Y43, V49) & ((V49 = lit_int_0)) & dp_d(Y43, V50) & ((V50 = lit_int_0))) => ((V48 = V49) | (V48 = V50) | (V49 = V50))))) & p_s(Y24, Y44) & ((?[V51 : dat, V52 : dat] : (dp_d(Y44, V51) & ((V51 = lit_int_0)) & dp_d(Y44, V52) & ((V52 = lit_int_0)) & (V51 != V52))) & (![V53 : dat, V54 : dat, V55 : dat] : ((dp_d(Y44, V53) & ((V53 = lit_int_0)) & dp_d(Y44, V54) & ((V54 = lit_int_0)) & dp_d(Y44, V55) & ((V55 = lit_int_0))) => ((V53 = V54) | (V53 = V55) | (V54 = V55))))) & p_s(Y24, Y45) & ((?[V56 : dat, V57 : dat] : (dp_d(Y45, V56) & ((V56 = lit_int_0)) & dp_d(Y45, V57) & ((V57 = lit_int_0)) & (V56 != V57))) & (![V58 : dat, V59 : dat, V60 : dat] : ((dp_d(Y45, V58) & ((V58 = lit_int_0)) & dp_d(Y45, V59) & ((V59 = lit_int_0)) & dp_d(Y45, V60) & ((V60 = lit_int_0))) => ((V58 = V59) | (V58 = V60) | (V59 = V60)))))) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))) & named(Z61) & p_r(Z61, X23) & p_r(Z61, Y24)) => (X23 = Y24)))).
tff(ax_6, axiom, p_r(i_a, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
