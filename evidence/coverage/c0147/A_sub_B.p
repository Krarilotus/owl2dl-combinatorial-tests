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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : ($false => (dp_d(X3, lit_int_1) & $true)))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ($false => (((V6 = lit_int_0)) | $true)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z69 : obj] : ((named(X7) & named(Y8) & ((?[Y9 : obj, Y10 : obj] : (p_r(Y9, X7) & ((?[Y11 : obj, Y12 : obj] : (p_r(Y9, Y11) & $false & p_r(Y9, Y12) & $false & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y9, Y13) & $false & p_r(Y9, Y14) & $false & p_r(Y9, Y15) & $false) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & p_r(Y10, X7) & ((?[Y16 : obj, Y17 : obj] : (p_r(Y10, Y16) & $false & p_r(Y10, Y17) & $false & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y10, Y18) & $false & p_r(Y10, Y19) & $false & p_r(Y10, Y20) & $false) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & (Y9 != Y10))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, X7) & ((?[Y24 : obj, Y25 : obj] : (p_r(Y21, Y24) & $false & p_r(Y21, Y25) & $false & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y21, Y26) & $false & p_r(Y21, Y27) & $false & p_r(Y21, Y28) & $false) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & p_r(Y22, X7) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y22, Y29) & $false & p_r(Y22, Y30) & $false & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y22, Y31) & $false & p_r(Y22, Y32) & $false & p_r(Y22, Y33) & $false) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_r(Y23, X7) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y23, Y34) & $false & p_r(Y23, Y35) & $false & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y23, Y36) & $false & p_r(Y23, Y37) & $false & p_r(Y23, Y38) & $false) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & ((?[Y39 : obj, Y40 : obj] : (p_r(Y39, Y8) & ((?[Y41 : obj, Y42 : obj] : (p_r(Y39, Y41) & $false & p_r(Y39, Y42) & $false & (Y41 != Y42))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y39, Y43) & $false & p_r(Y39, Y44) & $false & p_r(Y39, Y45) & $false) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45))))) & p_r(Y40, Y8) & ((?[Y46 : obj, Y47 : obj] : (p_r(Y40, Y46) & $false & p_r(Y40, Y47) & $false & (Y46 != Y47))) & (![Y48 : obj, Y49 : obj, Y50 : obj] : ((p_r(Y40, Y48) & $false & p_r(Y40, Y49) & $false & p_r(Y40, Y50) & $false) => ((Y48 = Y49) | (Y48 = Y50) | (Y49 = Y50))))) & (Y39 != Y40))) & (![Y51 : obj, Y52 : obj, Y53 : obj] : ((p_r(Y51, Y8) & ((?[Y54 : obj, Y55 : obj] : (p_r(Y51, Y54) & $false & p_r(Y51, Y55) & $false & (Y54 != Y55))) & (![Y56 : obj, Y57 : obj, Y58 : obj] : ((p_r(Y51, Y56) & $false & p_r(Y51, Y57) & $false & p_r(Y51, Y58) & $false) => ((Y56 = Y57) | (Y56 = Y58) | (Y57 = Y58))))) & p_r(Y52, Y8) & ((?[Y59 : obj, Y60 : obj] : (p_r(Y52, Y59) & $false & p_r(Y52, Y60) & $false & (Y59 != Y60))) & (![Y61 : obj, Y62 : obj, Y63 : obj] : ((p_r(Y52, Y61) & $false & p_r(Y52, Y62) & $false & p_r(Y52, Y63) & $false) => ((Y61 = Y62) | (Y61 = Y63) | (Y62 = Y63))))) & p_r(Y53, Y8) & ((?[Y64 : obj, Y65 : obj] : (p_r(Y53, Y64) & $false & p_r(Y53, Y65) & $false & (Y64 != Y65))) & (![Y66 : obj, Y67 : obj, Y68 : obj] : ((p_r(Y53, Y66) & $false & p_r(Y53, Y67) & $false & p_r(Y53, Y68) & $false) => ((Y66 = Y67) | (Y66 = Y68) | (Y67 = Y68)))))) => ((Y51 = Y52) | (Y51 = Y53) | (Y52 = Y53))))) & named(Z69) & p_r(X7, Z69) & p_r(Y8, Z69)) => (X7 = Y8)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
