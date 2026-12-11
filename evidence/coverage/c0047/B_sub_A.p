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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ((?[Y3 : obj] : (p_s(Y2, Y3) & ((?[Y4 : obj, Y5 : obj] : (p_s(Y3, Y4) & $false & p_s(Y3, Y5) & $false & (Y4 != Y5))) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y3, Y6) & $false & p_s(Y3, Y7) & $false & p_s(Y3, Y8) & $false) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))) & (![Y9 : obj, Y10 : obj] : ((p_s(Y2, Y9) & ((?[Y11 : obj, Y12 : obj] : (p_s(Y9, Y11) & $false & p_s(Y9, Y12) & $false & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y9, Y13) & $false & p_s(Y9, Y14) & $false & p_s(Y9, Y15) & $false) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & p_s(Y2, Y10) & ((?[Y16 : obj, Y17 : obj] : (p_s(Y10, Y16) & $false & p_s(Y10, Y17) & $false & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y10, Y18) & $false & p_s(Y10, Y19) & $false & p_s(Y10, Y20) & $false) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))))) => ((Y9 = Y10)))))))).
tff(ax_2, axiom, (![X21 : obj, V22 : dat] : (dp_d(X21, V22) => $true))).
tff(ax_3, axiom, (![X23 : obj, V24 : dat] : ($false => (![Y25 : obj, Y26 : obj] : ((p_r(X23, Y25) & (?[Y27 : obj, Y28 : obj] : (p_r(Y25, Y27) & $false & p_r(Y25, Y28) & $false & (Y27 != Y28))) & p_r(X23, Y26) & (?[Y29 : obj, Y30 : obj] : (p_r(Y26, Y29) & $false & p_r(Y26, Y30) & $false & (Y29 != Y30)))) => ((Y25 = Y26))))))).
tff(ax_4, axiom, (![X31 : obj, V32 : dat] : ($false => (((V32 = lit_int_1)) & (dt_integer(V32) & dt_int_ge1(V32)))))).
tff(ax_5, axiom, (![X33 : obj, Y34 : obj, Z39 : obj] : ((named(X33) & named(Y34) & (?[Y35 : obj] : (p_r(X33, Y35) & (?[Y36 : obj] : (p_s(Y35, Y36) & ((Y36 = i_b)))))) & (?[Y37 : obj] : (p_r(Y34, Y37) & (?[Y38 : obj] : (p_s(Y37, Y38) & ((Y38 = i_b)))))) & named(Z39) & p_r(X33, Z39) & p_r(Y34, Z39)) => (X33 = Y34)))).
tff(ax_6, axiom, (?[Y40 : obj] : (p_r(i_b, Y40) & (?[Y41 : obj] : ($true & p_r(Y41, i_a)))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
