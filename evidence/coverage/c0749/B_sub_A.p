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
tff(ax_1, axiom, (![X1 : obj] : (((?[V2 : dat] : ($false & dt_integer(V2))) & (![V3 : dat, V4 : dat] : (($false & dt_integer(V3) & $false & dt_integer(V4)) => ((V3 = V4))))) => p_r(X1, X1)))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) <=> p_s(X5, Y6)))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj, Z39 : obj] : ((named(X7) & named(Y8) & ((?[Y9 : obj, Y10 : obj] : (p_r(Y9, X7) & (?[Y11 : obj, Y12 : obj] : (p_r(Y9, Y11) & p_r(Y11, Y11) & p_r(Y9, Y12) & p_r(Y12, Y12) & (Y11 != Y12))) & p_r(Y10, X7) & (?[Y13 : obj, Y14 : obj] : (p_r(Y10, Y13) & p_r(Y13, Y13) & p_r(Y10, Y14) & p_r(Y14, Y14) & (Y13 != Y14))) & (Y9 != Y10))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, X7) & (?[Y18 : obj, Y19 : obj] : (p_r(Y15, Y18) & p_r(Y18, Y18) & p_r(Y15, Y19) & p_r(Y19, Y19) & (Y18 != Y19))) & p_r(Y16, X7) & (?[Y20 : obj, Y21 : obj] : (p_r(Y16, Y20) & p_r(Y20, Y20) & p_r(Y16, Y21) & p_r(Y21, Y21) & (Y20 != Y21))) & p_r(Y17, X7) & (?[Y22 : obj, Y23 : obj] : (p_r(Y17, Y22) & p_r(Y22, Y22) & p_r(Y17, Y23) & p_r(Y23, Y23) & (Y22 != Y23)))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & ((?[Y24 : obj, Y25 : obj] : (p_r(Y24, Y8) & (?[Y26 : obj, Y27 : obj] : (p_r(Y24, Y26) & p_r(Y26, Y26) & p_r(Y24, Y27) & p_r(Y27, Y27) & (Y26 != Y27))) & p_r(Y25, Y8) & (?[Y28 : obj, Y29 : obj] : (p_r(Y25, Y28) & p_r(Y28, Y28) & p_r(Y25, Y29) & p_r(Y29, Y29) & (Y28 != Y29))) & (Y24 != Y25))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, Y8) & (?[Y33 : obj, Y34 : obj] : (p_r(Y30, Y33) & p_r(Y33, Y33) & p_r(Y30, Y34) & p_r(Y34, Y34) & (Y33 != Y34))) & p_r(Y31, Y8) & (?[Y35 : obj, Y36 : obj] : (p_r(Y31, Y35) & p_r(Y35, Y35) & p_r(Y31, Y36) & p_r(Y36, Y36) & (Y35 != Y36))) & p_r(Y32, Y8) & (?[Y37 : obj, Y38 : obj] : (p_r(Y32, Y37) & p_r(Y37, Y37) & p_r(Y32, Y38) & p_r(Y38, Y38) & (Y37 != Y38)))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & named(Z39) & p_s(Z39, X7) & p_s(Z39, Y8)) => (X7 = Y8)))).
tff(ax_4, axiom, (![X40 : obj, Y41 : obj, Z46 : obj, W47 : dat] : ((named(X40) & named(Y41) & (![Y42 : obj] : ~(p_s(Y42, X40) & (![V43 : dat] : ($false => dt_integer(V43))))) & (![Y44 : obj] : ~(p_s(Y44, Y41) & (![V45 : dat] : ($false => dt_integer(V45))))) & named(Z46) & p_s(X40, Z46) & p_s(Y41, Z46) & dp_d(X40, W47) & dp_d(Y41, W47)) => (X40 = Y41)))).
tff(ax_5, axiom, ((?[Y48 : obj] : (p_s(i_b, Y48) & (![Y49 : obj] : (p_r(Y49, Y48) => p_r(Y49, i_a))))) & (![Y50 : obj, Y51 : obj] : ((p_s(i_b, Y50) & (![Y52 : obj] : (p_r(Y52, Y50) => p_r(Y52, i_a))) & p_s(i_b, Y51) & (![Y53 : obj] : (p_r(Y53, Y51) => p_r(Y53, i_a)))) => ((Y50 = Y51)))))).
tff(ax_6, axiom, dp_d(i_a, lit_int_1)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
