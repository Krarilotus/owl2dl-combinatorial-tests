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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_s(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => (~((![V5 : dat] : (dp_d(Y4, V5) => ((V5 = lit_int_0) | (V5 = lit_int_1))))))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : ($false => ((?[Y8 : obj, Y9 : obj] : (p_r(Y7, Y8) & ((?[Y10 : obj, Y11 : obj] : (p_r(Y10, Y8) & ((Y10 = i_a) | (Y10 = i_b)) & p_r(Y11, Y8) & ((Y11 = i_a) | (Y11 = i_b)) & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y8) & ((Y12 = i_a) | (Y12 = i_b)) & p_r(Y13, Y8) & ((Y13 = i_a) | (Y13 = i_b)) & p_r(Y14, Y8) & ((Y14 = i_a) | (Y14 = i_b))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & p_r(Y7, Y9) & ((?[Y15 : obj, Y16 : obj] : (p_r(Y15, Y9) & ((Y15 = i_a) | (Y15 = i_b)) & p_r(Y16, Y9) & ((Y16 = i_a) | (Y16 = i_b)) & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y9) & ((Y17 = i_a) | (Y17 = i_b)) & p_r(Y18, Y9) & ((Y18 = i_a) | (Y18 = i_b)) & p_r(Y19, Y9) & ((Y19 = i_a) | (Y19 = i_b))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & (Y8 != Y9))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y7, Y20) & ((?[Y23 : obj, Y24 : obj] : (p_r(Y23, Y20) & ((Y23 = i_a) | (Y23 = i_b)) & p_r(Y24, Y20) & ((Y24 = i_a) | (Y24 = i_b)) & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y20) & ((Y25 = i_a) | (Y25 = i_b)) & p_r(Y26, Y20) & ((Y26 = i_a) | (Y26 = i_b)) & p_r(Y27, Y20) & ((Y27 = i_a) | (Y27 = i_b))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & p_r(Y7, Y21) & ((?[Y28 : obj, Y29 : obj] : (p_r(Y28, Y21) & ((Y28 = i_a) | (Y28 = i_b)) & p_r(Y29, Y21) & ((Y29 = i_a) | (Y29 = i_b)) & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, Y21) & ((Y30 = i_a) | (Y30 = i_b)) & p_r(Y31, Y21) & ((Y31 = i_a) | (Y31 = i_b)) & p_r(Y32, Y21) & ((Y32 = i_a) | (Y32 = i_b))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & p_r(Y7, Y22) & ((?[Y33 : obj, Y34 : obj] : (p_r(Y33, Y22) & ((Y33 = i_a) | (Y33 = i_b)) & p_r(Y34, Y22) & ((Y34 = i_a) | (Y34 = i_b)) & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y35, Y22) & ((Y35 = i_a) | (Y35 = i_b)) & p_r(Y36, Y22) & ((Y36 = i_a) | (Y36 = i_b)) & p_r(Y37, Y22) & ((Y37 = i_a) | (Y37 = i_b))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37)))))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))))).
tff(ax_4, axiom, (![X38 : obj] : ~(p_s(X38, X38)))).
tff(ax_5, axiom, (![X39 : obj, V40 : dat] : (dp_d(X39, V40) <=> $false))).
tff(ax_6, axiom, (![X41 : obj, Y42 : obj, Z51 : obj, W52 : dat] : ((named(X41) & named(Y42) & ($true & (![Y43 : obj] : ~(p_r(X41, Y43) & ((?[Y44 : obj] : (p_r(Y43, Y44) & ((Y44 = i_a)))) & (![Y45 : obj, Y46 : obj] : ((p_r(Y43, Y45) & ((Y45 = i_a)) & p_r(Y43, Y46) & ((Y46 = i_a))) => ((Y45 = Y46)))))))) & ($true & (![Y47 : obj] : ~(p_r(Y42, Y47) & ((?[Y48 : obj] : (p_r(Y47, Y48) & ((Y48 = i_a)))) & (![Y49 : obj, Y50 : obj] : ((p_r(Y47, Y49) & ((Y49 = i_a)) & p_r(Y47, Y50) & ((Y50 = i_a))) => ((Y49 = Y50)))))))) & named(Z51) & p_s(X41, Z51) & p_s(Y42, Z51) & dp_d(X41, W52) & dp_d(Y42, W52)) => (X41 = Y42)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
