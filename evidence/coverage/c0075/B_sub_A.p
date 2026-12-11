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
tff(ax_1, axiom, (![X1 : obj] : ~(dp_d(X1, lit_int_1) & $true))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj] : (p_r(X2, Y3) => (~((![Y4 : obj] : (p_s(X2, Y4) => p_s(i_a, Y4)))))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => ~(p_r(X5, Y6))))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat] : ($false => ((?[Y9 : obj, Y10 : obj] : (p_s(Y9, X7) & (?[Y11 : obj, Y12 : obj] : (p_r(Y11, Y9) & dp_d(Y11, lit_int_1) & p_r(Y12, Y9) & dp_d(Y12, lit_int_1) & (Y11 != Y12))) & p_s(Y10, X7) & (?[Y13 : obj, Y14 : obj] : (p_r(Y13, Y10) & dp_d(Y13, lit_int_1) & p_r(Y14, Y10) & dp_d(Y14, lit_int_1) & (Y13 != Y14))) & (Y9 != Y10))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, X7) & (?[Y18 : obj, Y19 : obj] : (p_r(Y18, Y15) & dp_d(Y18, lit_int_1) & p_r(Y19, Y15) & dp_d(Y19, lit_int_1) & (Y18 != Y19))) & p_s(Y16, X7) & (?[Y20 : obj, Y21 : obj] : (p_r(Y20, Y16) & dp_d(Y20, lit_int_1) & p_r(Y21, Y16) & dp_d(Y21, lit_int_1) & (Y20 != Y21))) & p_s(Y17, X7) & (?[Y22 : obj, Y23 : obj] : (p_r(Y22, Y17) & dp_d(Y22, lit_int_1) & p_r(Y23, Y17) & dp_d(Y23, lit_int_1) & (Y22 != Y23)))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
tff(ax_5, axiom, (![X24 : obj, V25 : dat] : ($false => (~((dt_integer(V25) & dt_int_ge1(V25))))))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z58 : obj] : ((named(X26) & named(Y27) & ((?[Y28 : obj, Y29 : obj] : (p_r(Y28, X26) & (?[Y30 : obj, Y31 : obj] : (p_r(Y28, Y30) & p_s(Y30, Y30) & p_r(Y28, Y31) & p_s(Y31, Y31) & (Y30 != Y31))) & p_r(Y29, X26) & (?[Y32 : obj, Y33 : obj] : (p_r(Y29, Y32) & p_s(Y32, Y32) & p_r(Y29, Y33) & p_s(Y33, Y33) & (Y32 != Y33))) & (Y28 != Y29))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y34, X26) & (?[Y37 : obj, Y38 : obj] : (p_r(Y34, Y37) & p_s(Y37, Y37) & p_r(Y34, Y38) & p_s(Y38, Y38) & (Y37 != Y38))) & p_r(Y35, X26) & (?[Y39 : obj, Y40 : obj] : (p_r(Y35, Y39) & p_s(Y39, Y39) & p_r(Y35, Y40) & p_s(Y40, Y40) & (Y39 != Y40))) & p_r(Y36, X26) & (?[Y41 : obj, Y42 : obj] : (p_r(Y36, Y41) & p_s(Y41, Y41) & p_r(Y36, Y42) & p_s(Y42, Y42) & (Y41 != Y42)))) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) & ((?[Y43 : obj, Y44 : obj] : (p_r(Y43, Y27) & (?[Y45 : obj, Y46 : obj] : (p_r(Y43, Y45) & p_s(Y45, Y45) & p_r(Y43, Y46) & p_s(Y46, Y46) & (Y45 != Y46))) & p_r(Y44, Y27) & (?[Y47 : obj, Y48 : obj] : (p_r(Y44, Y47) & p_s(Y47, Y47) & p_r(Y44, Y48) & p_s(Y48, Y48) & (Y47 != Y48))) & (Y43 != Y44))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_r(Y49, Y27) & (?[Y52 : obj, Y53 : obj] : (p_r(Y49, Y52) & p_s(Y52, Y52) & p_r(Y49, Y53) & p_s(Y53, Y53) & (Y52 != Y53))) & p_r(Y50, Y27) & (?[Y54 : obj, Y55 : obj] : (p_r(Y50, Y54) & p_s(Y54, Y54) & p_r(Y50, Y55) & p_s(Y55, Y55) & (Y54 != Y55))) & p_r(Y51, Y27) & (?[Y56 : obj, Y57 : obj] : (p_r(Y51, Y56) & p_s(Y56, Y56) & p_r(Y51, Y57) & p_s(Y57, Y57) & (Y56 != Y57)))) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51))))) & named(Z58) & $true & $true) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
