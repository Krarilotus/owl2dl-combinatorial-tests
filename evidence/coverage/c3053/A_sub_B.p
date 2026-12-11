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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_r(Y3, Y2) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, Y3) & p_s(i_a, Y6) & p_r(Y7, Y3) & p_s(i_a, Y7) & p_r(Y8, Y3) & p_s(i_a, Y8)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & p_r(Y4, Y2) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y9, Y4) & p_s(i_a, Y9) & p_r(Y10, Y4) & p_s(i_a, Y10) & p_r(Y11, Y4) & p_s(i_a, Y11)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_r(Y5, Y2) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y5) & p_s(i_a, Y12) & p_r(Y13, Y5) & p_s(i_a, Y13) & p_r(Y14, Y5) & p_s(i_a, Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y16, X15) & p_s(Y17, X15)) => (Y16 = Y17)))).
tff(ax_3, axiom, (![X18 : obj, Y19 : obj, Z20 : obj] : (($true & $true) => $true))).
tff(ax_4, axiom, (![X21 : obj, Y22 : obj, Z59 : obj, W60 : dat] : ((named(X21) & named(Y22) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, X21) & ((?[V26 : dat, V27 : dat] : (dp_d(Y23, V26) & (dt_integer(V26) & dt_int_le0(V26)) & dp_d(Y23, V27) & (dt_integer(V27) & dt_int_le0(V27)) & (V26 != V27))) & (![V28 : dat, V29 : dat, V30 : dat] : ((dp_d(Y23, V28) & (dt_integer(V28) & dt_int_le0(V28)) & dp_d(Y23, V29) & (dt_integer(V29) & dt_int_le0(V29)) & dp_d(Y23, V30) & (dt_integer(V30) & dt_int_le0(V30))) => ((V28 = V29) | (V28 = V30) | (V29 = V30))))) & p_r(Y24, X21) & ((?[V31 : dat, V32 : dat] : (dp_d(Y24, V31) & (dt_integer(V31) & dt_int_le0(V31)) & dp_d(Y24, V32) & (dt_integer(V32) & dt_int_le0(V32)) & (V31 != V32))) & (![V33 : dat, V34 : dat, V35 : dat] : ((dp_d(Y24, V33) & (dt_integer(V33) & dt_int_le0(V33)) & dp_d(Y24, V34) & (dt_integer(V34) & dt_int_le0(V34)) & dp_d(Y24, V35) & (dt_integer(V35) & dt_int_le0(V35))) => ((V33 = V34) | (V33 = V35) | (V34 = V35))))) & p_r(Y25, X21) & ((?[V36 : dat, V37 : dat] : (dp_d(Y25, V36) & (dt_integer(V36) & dt_int_le0(V36)) & dp_d(Y25, V37) & (dt_integer(V37) & dt_int_le0(V37)) & (V36 != V37))) & (![V38 : dat, V39 : dat, V40 : dat] : ((dp_d(Y25, V38) & (dt_integer(V38) & dt_int_le0(V38)) & dp_d(Y25, V39) & (dt_integer(V39) & dt_int_le0(V39)) & dp_d(Y25, V40) & (dt_integer(V40) & dt_int_le0(V40))) => ((V38 = V39) | (V38 = V40) | (V39 = V40)))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_r(Y41, Y22) & ((?[V44 : dat, V45 : dat] : (dp_d(Y41, V44) & (dt_integer(V44) & dt_int_le0(V44)) & dp_d(Y41, V45) & (dt_integer(V45) & dt_int_le0(V45)) & (V44 != V45))) & (![V46 : dat, V47 : dat, V48 : dat] : ((dp_d(Y41, V46) & (dt_integer(V46) & dt_int_le0(V46)) & dp_d(Y41, V47) & (dt_integer(V47) & dt_int_le0(V47)) & dp_d(Y41, V48) & (dt_integer(V48) & dt_int_le0(V48))) => ((V46 = V47) | (V46 = V48) | (V47 = V48))))) & p_r(Y42, Y22) & ((?[V49 : dat, V50 : dat] : (dp_d(Y42, V49) & (dt_integer(V49) & dt_int_le0(V49)) & dp_d(Y42, V50) & (dt_integer(V50) & dt_int_le0(V50)) & (V49 != V50))) & (![V51 : dat, V52 : dat, V53 : dat] : ((dp_d(Y42, V51) & (dt_integer(V51) & dt_int_le0(V51)) & dp_d(Y42, V52) & (dt_integer(V52) & dt_int_le0(V52)) & dp_d(Y42, V53) & (dt_integer(V53) & dt_int_le0(V53))) => ((V51 = V52) | (V51 = V53) | (V52 = V53))))) & p_r(Y43, Y22) & ((?[V54 : dat, V55 : dat] : (dp_d(Y43, V54) & (dt_integer(V54) & dt_int_le0(V54)) & dp_d(Y43, V55) & (dt_integer(V55) & dt_int_le0(V55)) & (V54 != V55))) & (![V56 : dat, V57 : dat, V58 : dat] : ((dp_d(Y43, V56) & (dt_integer(V56) & dt_int_le0(V56)) & dp_d(Y43, V57) & (dt_integer(V57) & dt_int_le0(V57)) & dp_d(Y43, V58) & (dt_integer(V58) & dt_int_le0(V58))) => ((V56 = V57) | (V56 = V58) | (V57 = V58)))))) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43)))) & named(Z59) & p_r(X21, Z59) & p_r(Y22, Z59) & dp_d(X21, W60) & dp_d(Y22, W60)) => (X21 = Y22)))).
tff(ax_5, axiom, p_s(i_b, i_a)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
