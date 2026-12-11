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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_s(X3, Y5) & ((?[Y8 : obj, Y9 : obj] : (p_r(Y5, Y8) & $true & p_r(Y5, Y9) & $true & (Y8 != Y9))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(Y5, Y10) & $true & p_r(Y5, Y11) & $true & p_r(Y5, Y12) & $true) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & p_s(X3, Y6) & ((?[Y13 : obj, Y14 : obj] : (p_r(Y6, Y13) & $true & p_r(Y6, Y14) & $true & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y6, Y15) & $true & p_r(Y6, Y16) & $true & p_r(Y6, Y17) & $true) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & p_s(X3, Y7) & ((?[Y18 : obj, Y19 : obj] : (p_r(Y7, Y18) & $true & p_r(Y7, Y19) & $true & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y7, Y20) & $true & p_r(Y7, Y21) & $true & p_r(Y7, Y22) & $true) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
tff(ax_3, axiom, (![X23 : obj, Y24 : obj] : (p_s(Y24, X23) => ~(p_s(X23, Y24))))).
tff(ax_4, axiom, (![X25 : obj, V26 : dat] : ~(dp_d(X25, V26) & $false))).
tff(ax_5, axiom, (![X27 : obj, Y28 : obj, Z65 : obj] : ((named(X27) & named(Y28) & ((?[Y29 : obj] : (p_s(X27, Y29) & ((?[Y30 : obj, Y31 : obj] : (p_r(Y30, Y29) & $false & p_r(Y31, Y29) & $false & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y32, Y29) & $false & p_r(Y33, Y29) & $false & p_r(Y34, Y29) & $false) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))))) & (![Y35 : obj, Y36 : obj] : ((p_s(X27, Y35) & ((?[Y37 : obj, Y38 : obj] : (p_r(Y37, Y35) & $false & p_r(Y38, Y35) & $false & (Y37 != Y38))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y39, Y35) & $false & p_r(Y40, Y35) & $false & p_r(Y41, Y35) & $false) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & p_s(X27, Y36) & ((?[Y42 : obj, Y43 : obj] : (p_r(Y42, Y36) & $false & p_r(Y43, Y36) & $false & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y44, Y36) & $false & p_r(Y45, Y36) & $false & p_r(Y46, Y36) & $false) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46)))))) => ((Y35 = Y36))))) & ((?[Y47 : obj] : (p_s(Y28, Y47) & ((?[Y48 : obj, Y49 : obj] : (p_r(Y48, Y47) & $false & p_r(Y49, Y47) & $false & (Y48 != Y49))) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_r(Y50, Y47) & $false & p_r(Y51, Y47) & $false & p_r(Y52, Y47) & $false) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52))))))) & (![Y53 : obj, Y54 : obj] : ((p_s(Y28, Y53) & ((?[Y55 : obj, Y56 : obj] : (p_r(Y55, Y53) & $false & p_r(Y56, Y53) & $false & (Y55 != Y56))) & (![Y57 : obj, Y58 : obj, Y59 : obj] : ((p_r(Y57, Y53) & $false & p_r(Y58, Y53) & $false & p_r(Y59, Y53) & $false) => ((Y57 = Y58) | (Y57 = Y59) | (Y58 = Y59))))) & p_s(Y28, Y54) & ((?[Y60 : obj, Y61 : obj] : (p_r(Y60, Y54) & $false & p_r(Y61, Y54) & $false & (Y60 != Y61))) & (![Y62 : obj, Y63 : obj, Y64 : obj] : ((p_r(Y62, Y54) & $false & p_r(Y63, Y54) & $false & p_r(Y64, Y54) & $false) => ((Y62 = Y63) | (Y62 = Y64) | (Y63 = Y64)))))) => ((Y53 = Y54))))) & named(Z65) & p_s(X27, Z65) & p_s(Y28, Z65)) => (X27 = Y28)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
