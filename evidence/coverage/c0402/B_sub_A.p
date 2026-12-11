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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (![Y3 : obj] : (p_s(Y3, Y2) => $true))))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : ($false => $true))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : (dp_d(X6, V7) => ((?[Y8 : obj, Y9 : obj] : (p_s(Y8, X6) & ((?[Y10 : obj, Y11 : obj] : (p_s(Y10, Y8) & $false & p_s(Y11, Y8) & $false & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y8) & $false & p_s(Y13, Y8) & $false & p_s(Y14, Y8) & $false) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & p_s(Y9, X6) & ((?[Y15 : obj, Y16 : obj] : (p_s(Y15, Y9) & $false & p_s(Y16, Y9) & $false & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y17, Y9) & $false & p_s(Y18, Y9) & $false & p_s(Y19, Y9) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & (Y8 != Y9))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, X6) & ((?[Y23 : obj, Y24 : obj] : (p_s(Y23, Y20) & $false & p_s(Y24, Y20) & $false & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y25, Y20) & $false & p_s(Y26, Y20) & $false & p_s(Y27, Y20) & $false) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & p_s(Y21, X6) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y28, Y21) & $false & p_s(Y29, Y21) & $false & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, Y21) & $false & p_s(Y31, Y21) & $false & p_s(Y32, Y21) & $false) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & p_s(Y22, X6) & ((?[Y33 : obj, Y34 : obj] : (p_s(Y33, Y22) & $false & p_s(Y34, Y22) & $false & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y35, Y22) & $false & p_s(Y36, Y22) & $false & p_s(Y37, Y22) & $false) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37)))))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))))).
tff(ax_4, axiom, (![X38 : obj, V39 : dat] : ($false => (dt_integer(V39) | dt_string(V39))))).
tff(ax_5, axiom, (![X40 : obj, V41 : dat, V42 : dat] : ((dp_d(X40, V41) & dp_d(X40, V42)) => (V41 = V42)))).
tff(ax_6, axiom, (![X43 : obj, Y44 : obj, Z49 : obj, W50 : dat] : ((named(X43) & named(Y44) & ($true & (![Y45 : obj] : ~(p_r(X43, Y45) & (?[Y46 : obj] : (p_s(Y45, Y46) & c_B(Y46)))))) & ($true & (![Y47 : obj] : ~(p_r(Y44, Y47) & (?[Y48 : obj] : (p_s(Y47, Y48) & c_B(Y48)))))) & named(Z49) & p_r(X43, Z49) & p_r(Y44, Z49) & dp_d(X43, W50) & dp_d(Y44, W50)) => (X43 = Y44)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
