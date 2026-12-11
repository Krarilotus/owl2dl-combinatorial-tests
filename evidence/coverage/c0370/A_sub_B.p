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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => (![Y3 : obj] : ~(p_s(X1, Y3) & ((?[V4 : dat, V5 : dat] : (dp_d(Y3, V4) & dt_string(V4) & dp_d(Y3, V5) & dt_string(V5) & (V4 != V5))) & (![V6 : dat, V7 : dat, V8 : dat] : ((dp_d(Y3, V6) & dt_string(V6) & dp_d(Y3, V7) & dt_string(V7) & dp_d(Y3, V8) & dt_string(V8)) => ((V6 = V7) | (V6 = V8) | (V7 = V8)))))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : ($false => (![V11 : dat, V12 : dat, V13 : dat] : ((dp_d(X9, V11) & (~(((V11 = lit_int_0)))) & dp_d(X9, V12) & (~(((V12 = lit_int_0)))) & dp_d(X9, V13) & (~(((V13 = lit_int_0))))) => ((V11 = V12) | (V11 = V13) | (V12 = V13))))))).
tff(ax_3, axiom, (![X14 : obj, Y15 : obj] : (p_r(X14, Y15) => (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y16, Y15) & (?[Y19 : obj] : (p_r(Y16, Y19) & c_B(Y19))) & p_r(Y17, Y15) & (?[Y20 : obj] : (p_r(Y17, Y20) & c_B(Y20))) & p_r(Y18, Y15) & (?[Y21 : obj] : (p_r(Y18, Y21) & c_B(Y21)))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))))).
tff(ax_4, axiom, (![X22 : obj, V23 : dat, V24 : dat] : (($false & $false) => (V23 = V24)))).
tff(ax_5, axiom, (![X25 : obj, Y26 : obj, Z31 : obj, W32 : dat] : ((named(X25) & named(Y26) & ($true & (![Y27 : obj] : ~(p_r(X25, Y27) & (![Y28 : obj] : (p_s(Y28, Y27) => ((Y28 = i_a))))))) & ($true & (![Y29 : obj] : ~(p_r(Y26, Y29) & (![Y30 : obj] : (p_s(Y30, Y29) => ((Y30 = i_a))))))) & named(Z31) & $true & $true & dp_d(X25, W32) & dp_d(Y26, W32)) => (X25 = Y26)))).
tff(ax_6, axiom, (![X33 : obj, Y34 : obj, Z39 : obj] : ((named(X33) & named(Y34) & (![Y35 : obj] : ~(p_r(Y35, X33) & (?[Y36 : obj] : (p_r(Y36, Y35) & p_s(Y36, Y36))))) & (![Y37 : obj] : ~(p_r(Y37, Y34) & (?[Y38 : obj] : (p_r(Y38, Y37) & p_s(Y38, Y38))))) & named(Z39) & $true & $true) => (X33 = Y34)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
