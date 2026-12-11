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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_r(Y3, X1) & ((?[V6 : dat, V7 : dat] : (dp_d(Y3, V6) & dt_string(V6) & dp_d(Y3, V7) & dt_string(V7) & (V6 != V7))) & (![V8 : dat, V9 : dat, V10 : dat] : ((dp_d(Y3, V8) & dt_string(V8) & dp_d(Y3, V9) & dt_string(V9) & dp_d(Y3, V10) & dt_string(V10)) => ((V8 = V9) | (V8 = V10) | (V9 = V10))))) & p_r(Y4, X1) & ((?[V11 : dat, V12 : dat] : (dp_d(Y4, V11) & dt_string(V11) & dp_d(Y4, V12) & dt_string(V12) & (V11 != V12))) & (![V13 : dat, V14 : dat, V15 : dat] : ((dp_d(Y4, V13) & dt_string(V13) & dp_d(Y4, V14) & dt_string(V14) & dp_d(Y4, V15) & dt_string(V15)) => ((V13 = V14) | (V13 = V15) | (V14 = V15))))) & p_r(Y5, X1) & ((?[V16 : dat, V17 : dat] : (dp_d(Y5, V16) & dt_string(V16) & dp_d(Y5, V17) & dt_string(V17) & (V16 != V17))) & (![V18 : dat, V19 : dat, V20 : dat] : ((dp_d(Y5, V18) & dt_string(V18) & dp_d(Y5, V19) & dt_string(V19) & dp_d(Y5, V20) & dt_string(V20)) => ((V18 = V19) | (V18 = V20) | (V19 = V20)))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X21 : obj, Y22 : obj, Y23 : obj] : ((p_r(X21, Y22) & p_r(X21, Y23)) => (Y22 = Y23)))).
tff(ax_3, axiom, (![X24 : obj, V25 : dat] : (dp_d(X24, V25) <=> $false))).
tff(ax_4, axiom, (![X26 : obj, Y27 : obj, Z52 : obj] : ((named(X26) & named(Y27) & (![Y28 : obj, Y29 : obj] : ((p_r(X26, Y28) & ((?[Y30 : obj, Y31 : obj] : (p_s(Y28, Y30) & p_r(Y30, Y30) & p_s(Y28, Y31) & p_r(Y31, Y31) & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y28, Y32) & p_r(Y32, Y32) & p_s(Y28, Y33) & p_r(Y33, Y33) & p_s(Y28, Y34) & p_r(Y34, Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) & p_r(X26, Y29) & ((?[Y35 : obj, Y36 : obj] : (p_s(Y29, Y35) & p_r(Y35, Y35) & p_s(Y29, Y36) & p_r(Y36, Y36) & (Y35 != Y36))) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_s(Y29, Y37) & p_r(Y37, Y37) & p_s(Y29, Y38) & p_r(Y38, Y38) & p_s(Y29, Y39) & p_r(Y39, Y39)) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39)))))) => ((Y28 = Y29)))) & (![Y40 : obj, Y41 : obj] : ((p_r(Y27, Y40) & ((?[Y42 : obj, Y43 : obj] : (p_s(Y40, Y42) & p_r(Y42, Y42) & p_s(Y40, Y43) & p_r(Y43, Y43) & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_s(Y40, Y44) & p_r(Y44, Y44) & p_s(Y40, Y45) & p_r(Y45, Y45) & p_s(Y40, Y46) & p_r(Y46, Y46)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) & p_r(Y27, Y41) & ((?[Y47 : obj, Y48 : obj] : (p_s(Y41, Y47) & p_r(Y47, Y47) & p_s(Y41, Y48) & p_r(Y48, Y48) & (Y47 != Y48))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_s(Y41, Y49) & p_r(Y49, Y49) & p_s(Y41, Y50) & p_r(Y50, Y50) & p_s(Y41, Y51) & p_r(Y51, Y51)) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51)))))) => ((Y40 = Y41)))) & named(Z52) & p_s(Z52, X26) & p_s(Z52, Y27)) => (X26 = Y27)))).
tff(ax_5, axiom, (![X53 : obj, Y54 : obj, Z57 : obj, W58 : dat] : ((named(X53) & named(Y54) & (~((?[Y55 : obj] : (p_s(Y55, X53) & p_s(Y55, Y55))))) & (~((?[Y56 : obj] : (p_s(Y56, Y54) & p_s(Y56, Y56))))) & named(Z57) & p_s(Z57, X53) & p_s(Z57, Y54) & dp_d(X53, W58) & dp_d(Y54, W58)) => (X53 = Y54)))).
tff(ax_6, axiom, (![X59 : obj, Y60 : obj, Z61 : obj, W62 : dat] : ((named(X59) & named(Y60) & (p_s(X59, X59) | p_r(i_a, X59)) & (p_s(Y60, Y60) | p_r(i_a, Y60)) & named(Z61) & p_s(X59, Z61) & p_s(Y60, Z61) & dp_d(X59, W62) & dp_d(Y60, W62)) => (X59 = Y60)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
