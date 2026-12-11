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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => ((?[Y5 : obj, Y6 : obj] : (p_r(Y5, Y4) & ((?[V7 : dat, V8 : dat] : (dp_d(Y5, V7) & dt_integer(V7) & dp_d(Y5, V8) & dt_integer(V8) & (V7 != V8))) & (![V9 : dat, V10 : dat, V11 : dat] : ((dp_d(Y5, V9) & dt_integer(V9) & dp_d(Y5, V10) & dt_integer(V10) & dp_d(Y5, V11) & dt_integer(V11)) => ((V9 = V10) | (V9 = V11) | (V10 = V11))))) & p_r(Y6, Y4) & ((?[V12 : dat, V13 : dat] : (dp_d(Y6, V12) & dt_integer(V12) & dp_d(Y6, V13) & dt_integer(V13) & (V12 != V13))) & (![V14 : dat, V15 : dat, V16 : dat] : ((dp_d(Y6, V14) & dt_integer(V14) & dp_d(Y6, V15) & dt_integer(V15) & dp_d(Y6, V16) & dt_integer(V16)) => ((V14 = V15) | (V14 = V16) | (V15 = V16))))) & (Y5 != Y6))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y4) & ((?[V20 : dat, V21 : dat] : (dp_d(Y17, V20) & dt_integer(V20) & dp_d(Y17, V21) & dt_integer(V21) & (V20 != V21))) & (![V22 : dat, V23 : dat, V24 : dat] : ((dp_d(Y17, V22) & dt_integer(V22) & dp_d(Y17, V23) & dt_integer(V23) & dp_d(Y17, V24) & dt_integer(V24)) => ((V22 = V23) | (V22 = V24) | (V23 = V24))))) & p_r(Y18, Y4) & ((?[V25 : dat, V26 : dat] : (dp_d(Y18, V25) & dt_integer(V25) & dp_d(Y18, V26) & dt_integer(V26) & (V25 != V26))) & (![V27 : dat, V28 : dat, V29 : dat] : ((dp_d(Y18, V27) & dt_integer(V27) & dp_d(Y18, V28) & dt_integer(V28) & dp_d(Y18, V29) & dt_integer(V29)) => ((V27 = V28) | (V27 = V29) | (V28 = V29))))) & p_r(Y19, Y4) & ((?[V30 : dat, V31 : dat] : (dp_d(Y19, V30) & dt_integer(V30) & dp_d(Y19, V31) & dt_integer(V31) & (V30 != V31))) & (![V32 : dat, V33 : dat, V34 : dat] : ((dp_d(Y19, V32) & dt_integer(V32) & dp_d(Y19, V33) & dt_integer(V33) & dp_d(Y19, V34) & dt_integer(V34)) => ((V32 = V33) | (V32 = V34) | (V33 = V34)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
tff(ax_3, axiom, (![X35 : obj, Y36 : obj] : (p_r(Y36, X35) => ((?[Y37 : obj, Y38 : obj] : (p_r(Y36, Y37) & ((?[Y39 : obj, Y40 : obj] : (p_s(Y39, Y37) & c_A(Y39) & p_s(Y40, Y37) & c_A(Y40) & (Y39 != Y40))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_s(Y41, Y37) & c_A(Y41) & p_s(Y42, Y37) & c_A(Y42) & p_s(Y43, Y37) & c_A(Y43)) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43))))) & p_r(Y36, Y38) & ((?[Y44 : obj, Y45 : obj] : (p_s(Y44, Y38) & c_A(Y44) & p_s(Y45, Y38) & c_A(Y45) & (Y44 != Y45))) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_s(Y46, Y38) & c_A(Y46) & p_s(Y47, Y38) & c_A(Y47) & p_s(Y48, Y38) & c_A(Y48)) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48))))) & (Y37 != Y38))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_r(Y36, Y49) & ((?[Y52 : obj, Y53 : obj] : (p_s(Y52, Y49) & c_A(Y52) & p_s(Y53, Y49) & c_A(Y53) & (Y52 != Y53))) & (![Y54 : obj, Y55 : obj, Y56 : obj] : ((p_s(Y54, Y49) & c_A(Y54) & p_s(Y55, Y49) & c_A(Y55) & p_s(Y56, Y49) & c_A(Y56)) => ((Y54 = Y55) | (Y54 = Y56) | (Y55 = Y56))))) & p_r(Y36, Y50) & ((?[Y57 : obj, Y58 : obj] : (p_s(Y57, Y50) & c_A(Y57) & p_s(Y58, Y50) & c_A(Y58) & (Y57 != Y58))) & (![Y59 : obj, Y60 : obj, Y61 : obj] : ((p_s(Y59, Y50) & c_A(Y59) & p_s(Y60, Y50) & c_A(Y60) & p_s(Y61, Y50) & c_A(Y61)) => ((Y59 = Y60) | (Y59 = Y61) | (Y60 = Y61))))) & p_r(Y36, Y51) & ((?[Y62 : obj, Y63 : obj] : (p_s(Y62, Y51) & c_A(Y62) & p_s(Y63, Y51) & c_A(Y63) & (Y62 != Y63))) & (![Y64 : obj, Y65 : obj, Y66 : obj] : ((p_s(Y64, Y51) & c_A(Y64) & p_s(Y65, Y51) & c_A(Y65) & p_s(Y66, Y51) & c_A(Y66)) => ((Y64 = Y65) | (Y64 = Y66) | (Y65 = Y66)))))) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51)))))))).
tff(ax_4, axiom, (![X67 : obj, Y68 : obj] : (p_s(X67, Y68) => ~(p_s(Y68, X67))))).
tff(ax_5, axiom, (![V69 : dat] : (dt_def_dt(V69) <=> (((V69 = lit_int_0) | (V69 = lit_int_1)) & dt_string(V69))))).
tff(ax_6, axiom, (![X70 : obj, Y71 : obj, Z80 : obj, W81 : dat] : ((named(X70) & named(Y71) & (?[Y72 : obj, Y73 : obj] : (p_s(X70, Y72) & (![Y74 : obj] : (p_s(Y74, Y72) => $false)) & p_s(X70, Y73) & (![Y75 : obj] : (p_s(Y75, Y73) => $false)) & (Y72 != Y73))) & (?[Y76 : obj, Y77 : obj] : (p_s(Y71, Y76) & (![Y78 : obj] : (p_s(Y78, Y76) => $false)) & p_s(Y71, Y77) & (![Y79 : obj] : (p_s(Y79, Y77) => $false)) & (Y76 != Y77))) & named(Z80) & p_s(X70, Z80) & p_s(Y71, Z80) & dp_d(X70, W81) & dp_d(Y71, W81)) => (X70 = Y71)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
