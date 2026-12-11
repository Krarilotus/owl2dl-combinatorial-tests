% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => ((?[Y3 : obj] : (p_r(Y3, Y2) & (![V4 : dat, V5 : dat, V6 : dat] : ((dp_d(Y3, V4) & ((V4 = lit_int_0)) & dp_d(Y3, V5) & ((V5 = lit_int_0)) & dp_d(Y3, V6) & ((V6 = lit_int_0))) => ((V4 = V5) | (V4 = V6) | (V5 = V6)))))) & (![Y7 : obj, Y8 : obj] : ((p_r(Y7, Y2) & (![V9 : dat, V10 : dat, V11 : dat] : ((dp_d(Y7, V9) & ((V9 = lit_int_0)) & dp_d(Y7, V10) & ((V10 = lit_int_0)) & dp_d(Y7, V11) & ((V11 = lit_int_0))) => ((V9 = V10) | (V9 = V11) | (V10 = V11)))) & p_r(Y8, Y2) & (![V12 : dat, V13 : dat, V14 : dat] : ((dp_d(Y8, V12) & ((V12 = lit_int_0)) & dp_d(Y8, V13) & ((V13 = lit_int_0)) & dp_d(Y8, V14) & ((V14 = lit_int_0))) => ((V12 = V13) | (V12 = V14) | (V13 = V14))))) => ((Y7 = Y8)))))))).
tff(ax_2, axiom, (![X15 : obj, Y16 : obj] : (p_r(Y16, X15) => (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y16, Y17) & (?[Y20 : obj] : (p_s(Y20, Y17) & $false)) & p_s(Y16, Y18) & (?[Y21 : obj] : (p_s(Y21, Y18) & $false)) & p_s(Y16, Y19) & (?[Y22 : obj] : (p_s(Y22, Y19) & $false))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))))).
tff(ax_3, axiom, (![X23 : obj, Y24 : obj] : ($true => $true))).
tff(ax_4, axiom, (![X25 : obj, V26 : dat] : (dp_d(X25, V26) <=> $false))).
tff(ax_5, axiom, (![X27 : obj, V28 : dat] : ($false => ((?[Y29 : obj, Y30 : obj] : (p_r(Y29, X27) & (![Y31 : obj] : ~(p_r(Y29, Y31) & p_s(Y31, Y31))) & p_r(Y30, X27) & (![Y32 : obj] : ~(p_r(Y30, Y32) & p_s(Y32, Y32))) & (Y29 != Y30))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y33, X27) & (![Y36 : obj] : ~(p_r(Y33, Y36) & p_s(Y36, Y36))) & p_r(Y34, X27) & (![Y37 : obj] : ~(p_r(Y34, Y37) & p_s(Y37, Y37))) & p_r(Y35, X27) & (![Y38 : obj] : ~(p_r(Y35, Y38) & p_s(Y38, Y38)))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
