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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (c_B(X1) | $true)))).
tff(ax_2, axiom, (![X2 : obj] : ~(c_B(X2) & $true))).
tff(ax_3, axiom, (![X3 : obj] : ~(p_r(X3, X3)))).
tff(ax_4, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) => (![Y6 : obj] : (p_s(X4, Y6) => $true))))).
tff(ax_5, axiom, (![X7 : obj, Y8 : obj, Z21 : obj, W22 : dat] : ((named(X7) & named(Y8) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(X7, Y9) & (?[Y12 : obj] : (p_s(Y9, Y12) & ((Y12 = i_a)))) & p_r(X7, Y10) & (?[Y13 : obj] : (p_s(Y10, Y13) & ((Y13 = i_a)))) & p_r(X7, Y11) & (?[Y14 : obj] : (p_s(Y11, Y14) & ((Y14 = i_a))))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y8, Y15) & (?[Y18 : obj] : (p_s(Y15, Y18) & ((Y18 = i_a)))) & p_r(Y8, Y16) & (?[Y19 : obj] : (p_s(Y16, Y19) & ((Y19 = i_a)))) & p_r(Y8, Y17) & (?[Y20 : obj] : (p_s(Y17, Y20) & ((Y20 = i_a))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & named(Z21) & p_s(X7, Z21) & p_s(Y8, Z21) & dp_d(X7, W22) & dp_d(Y8, W22)) => (X7 = Y8)))).
tff(ax_6, axiom, (![X23 : obj, Y24 : obj, Z65 : obj, W66 : dat] : ((named(X23) & named(Y24) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y25, X23) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, Y25) & $false & p_s(Y28, Y25) & $false & p_s(Y29, Y25) & $false) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & p_s(Y26, X23) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, Y26) & $false & p_s(Y31, Y26) & $false & p_s(Y32, Y26) & $false) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & (Y25 != Y26))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y33, X23) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y36, Y33) & $false & p_s(Y37, Y33) & $false & p_s(Y38, Y33) & $false) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & p_s(Y34, X23) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(Y39, Y34) & $false & p_s(Y40, Y34) & $false & p_s(Y41, Y34) & $false) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))) & p_s(Y35, X23) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_s(Y42, Y35) & $false & p_s(Y43, Y35) & $false & p_s(Y44, Y35) & $false) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44))))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & ((?[Y45 : obj, Y46 : obj] : (p_s(Y45, Y24) & (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_s(Y47, Y45) & $false & p_s(Y48, Y45) & $false & p_s(Y49, Y45) & $false) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49)))) & p_s(Y46, Y24) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_s(Y50, Y46) & $false & p_s(Y51, Y46) & $false & p_s(Y52, Y46) & $false) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52)))) & (Y45 != Y46))) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_s(Y53, Y24) & (![Y56 : obj, Y57 : obj, Y58 : obj] : ((p_s(Y56, Y53) & $false & p_s(Y57, Y53) & $false & p_s(Y58, Y53) & $false) => ((Y56 = Y57) | (Y56 = Y58) | (Y57 = Y58)))) & p_s(Y54, Y24) & (![Y59 : obj, Y60 : obj, Y61 : obj] : ((p_s(Y59, Y54) & $false & p_s(Y60, Y54) & $false & p_s(Y61, Y54) & $false) => ((Y59 = Y60) | (Y59 = Y61) | (Y60 = Y61)))) & p_s(Y55, Y24) & (![Y62 : obj, Y63 : obj, Y64 : obj] : ((p_s(Y62, Y55) & $false & p_s(Y63, Y55) & $false & p_s(Y64, Y55) & $false) => ((Y62 = Y63) | (Y62 = Y64) | (Y63 = Y64))))) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55))))) & named(Z65) & p_r(Z65, X23) & p_r(Z65, Y24) & dp_d(X23, W66) & dp_d(Y24, W66)) => (X23 = Y24)))).
tff(ax_7, axiom, (![X67 : obj, Y68 : obj, Z73 : obj] : ((named(X67) & named(Y68) & (?[Y69 : obj] : ($false & (![V70 : dat] : ($false => $true)))) & (?[Y71 : obj] : ($false & (![V72 : dat] : ($false => $true)))) & named(Z73) & p_s(X67, Z73) & p_s(Y68, Z73)) => (X67 = Y68)))).
