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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z5 : obj] : (($false & $false) => $false))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : ($false => $true))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z18 : obj] : ((named(X8) & named(Y9) & (?[Y10 : obj, Y11 : obj] : (p_r(Y10, X8) & (![Y12 : obj] : (p_r(Y10, Y12) => c_A(Y12))) & p_r(Y11, X8) & (![Y13 : obj] : (p_r(Y11, Y13) => c_A(Y13))) & (Y10 != Y11))) & (?[Y14 : obj, Y15 : obj] : (p_r(Y14, Y9) & (![Y16 : obj] : (p_r(Y14, Y16) => c_A(Y16))) & p_r(Y15, Y9) & (![Y17 : obj] : (p_r(Y15, Y17) => c_A(Y17))) & (Y14 != Y15))) & named(Z18) & p_r(X8, Z18) & p_r(Y9, Z18)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z37 : obj, W38 : dat] : ((named(X19) & named(Y20) & (?[Y21 : obj, Y22 : obj] : (p_s(Y21, X19) & ((?[Y23 : obj] : (p_r(Y23, Y21) & p_r(Y23, Y23))) & (![Y24 : obj, Y25 : obj] : ((p_r(Y24, Y21) & p_r(Y24, Y24) & p_r(Y25, Y21) & p_r(Y25, Y25)) => ((Y24 = Y25))))) & p_s(Y22, X19) & ((?[Y26 : obj] : (p_r(Y26, Y22) & p_r(Y26, Y26))) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y22) & p_r(Y27, Y27) & p_r(Y28, Y22) & p_r(Y28, Y28)) => ((Y27 = Y28))))) & (Y21 != Y22))) & (?[Y29 : obj, Y30 : obj] : (p_s(Y29, Y20) & ((?[Y31 : obj] : (p_r(Y31, Y29) & p_r(Y31, Y31))) & (![Y32 : obj, Y33 : obj] : ((p_r(Y32, Y29) & p_r(Y32, Y32) & p_r(Y33, Y29) & p_r(Y33, Y33)) => ((Y32 = Y33))))) & p_s(Y30, Y20) & ((?[Y34 : obj] : (p_r(Y34, Y30) & p_r(Y34, Y34))) & (![Y35 : obj, Y36 : obj] : ((p_r(Y35, Y30) & p_r(Y35, Y35) & p_r(Y36, Y30) & p_r(Y36, Y36)) => ((Y35 = Y36))))) & (Y29 != Y30))) & named(Z37) & $true & $true & dp_d(X19, W38) & dp_d(Y20, W38)) => (X19 = Y20)))).
tff(ax_6, axiom, ~($true)).
