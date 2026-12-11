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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(Y2, Y3) & (![V6 : dat, V7 : dat, V8 : dat] : ((dp_d(Y3, V6) & dt_integer(V6) & dp_d(Y3, V7) & dt_integer(V7) & dp_d(Y3, V8) & dt_integer(V8)) => ((V6 = V7) | (V6 = V8) | (V7 = V8)))) & p_s(Y2, Y4) & (![V9 : dat, V10 : dat, V11 : dat] : ((dp_d(Y4, V9) & dt_integer(V9) & dp_d(Y4, V10) & dt_integer(V10) & dp_d(Y4, V11) & dt_integer(V11)) => ((V9 = V10) | (V9 = V11) | (V10 = V11)))) & p_s(Y2, Y5) & (![V12 : dat, V13 : dat, V14 : dat] : ((dp_d(Y5, V12) & dt_integer(V12) & dp_d(Y5, V13) & dt_integer(V13) & dp_d(Y5, V14) & dt_integer(V14)) => ((V12 = V13) | (V12 = V14) | (V13 = V14))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X15 : obj, Y16 : obj] : (p_r(Y16, X15) => p_r(X15, Y16)))).
tff(ax_3, axiom, (![X17 : obj, Y18 : obj] : (p_s(X17, Y18) => ~(p_s(Y18, X17))))).
tff(ax_4, axiom, (![X19 : obj, V20 : dat] : (dp_d(X19, V20) => (((V20 = lit_int_0) | (V20 = lit_int_1)) & (dt_integer(V20) & dt_int_le0(V20)))))).
tff(ax_5, axiom, (![X21 : obj, Y22 : obj, Z31 : obj, W32 : dat] : ((named(X21) & named(Y22) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, X21) & (![V25 : dat] : (dp_d(Y23, V25) => ((V25 = lit_int_1)))) & p_r(Y24, X21) & (![V26 : dat] : (dp_d(Y24, V26) => ((V26 = lit_int_1))))) => ((Y23 = Y24)))) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y22) & (![V29 : dat] : (dp_d(Y27, V29) => ((V29 = lit_int_1)))) & p_r(Y28, Y22) & (![V30 : dat] : (dp_d(Y28, V30) => ((V30 = lit_int_1))))) => ((Y27 = Y28)))) & named(Z31) & p_s(Z31, X21) & p_s(Z31, Y22) & dp_d(X21, W32) & dp_d(Y22, W32)) => (X21 = Y22)))).
tff(ax_6, axiom, ((?[Y33 : obj, Y34 : obj] : (p_r(i_b, Y33) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y35, Y33) & p_s(Y35, Y35) & p_r(Y36, Y33) & p_s(Y36, Y36) & p_r(Y37, Y33) & p_s(Y37, Y37)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37)))) & p_r(i_b, Y34) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y38, Y34) & p_s(Y38, Y38) & p_r(Y39, Y34) & p_s(Y39, Y39) & p_r(Y40, Y34) & p_s(Y40, Y40)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40)))) & (Y33 != Y34))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_r(i_b, Y41) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y44, Y41) & p_s(Y44, Y44) & p_r(Y45, Y41) & p_s(Y45, Y45) & p_r(Y46, Y41) & p_s(Y46, Y46)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46)))) & p_r(i_b, Y42) & (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_r(Y47, Y42) & p_s(Y47, Y47) & p_r(Y48, Y42) & p_s(Y48, Y48) & p_r(Y49, Y42) & p_s(Y49, Y49)) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49)))) & p_r(i_b, Y43) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_r(Y50, Y43) & p_s(Y50, Y50) & p_r(Y51, Y43) & p_s(Y51, Y51) & p_r(Y52, Y43) & p_s(Y52, Y52)) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52))))) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43)))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
