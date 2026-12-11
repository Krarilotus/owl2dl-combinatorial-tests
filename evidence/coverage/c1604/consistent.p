% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj] : ~(p_s(X1, Y3) & (?[Y4 : obj] : (p_r(Y3, Y4) & $false))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => ($true & (![Y7 : obj] : ~(p_r(Y7, Y6) & $true)))))).
tff(ax_3, axiom, (![X8 : obj] : p_r(X8, X8))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => ~(p_s(X9, Y10))))).
tff(ax_5, axiom, (![X11 : obj, V12 : dat] : (dp_d(X11, V12) => (![Y13 : obj] : (p_s(Y13, X11) => (![V14 : dat, V15 : dat, V16 : dat] : (($false & $true & $false & $true & $false & $true) => ((V14 = V15) | (V14 = V16) | (V15 = V16))))))))).
tff(ax_6, axiom, (![X17 : obj, V18 : dat] : ($false => ((?[Y19 : obj, Y20 : obj] : (p_s(Y19, X17) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y19, Y21) & dp_d(Y21, lit_int_0) & p_s(Y19, Y22) & dp_d(Y22, lit_int_0) & p_s(Y19, Y23) & dp_d(Y23, lit_int_0)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & p_s(Y20, X17) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y20, Y24) & dp_d(Y24, lit_int_0) & p_s(Y20, Y25) & dp_d(Y25, lit_int_0) & p_s(Y20, Y26) & dp_d(Y26, lit_int_0)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & (Y19 != Y20))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, X17) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y27, Y30) & dp_d(Y30, lit_int_0) & p_s(Y27, Y31) & dp_d(Y31, lit_int_0) & p_s(Y27, Y32) & dp_d(Y32, lit_int_0)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & p_s(Y28, X17) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y28, Y33) & dp_d(Y33, lit_int_0) & p_s(Y28, Y34) & dp_d(Y34, lit_int_0) & p_s(Y28, Y35) & dp_d(Y35, lit_int_0)) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))) & p_s(Y29, X17) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y29, Y36) & dp_d(Y36, lit_int_0) & p_s(Y29, Y37) & dp_d(Y37, lit_int_0) & p_s(Y29, Y38) & dp_d(Y38, lit_int_0)) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))))))).
