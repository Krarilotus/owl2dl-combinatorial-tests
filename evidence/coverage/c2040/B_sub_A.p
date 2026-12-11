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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (![Y3 : obj] : ($true => (?[Y4 : obj] : (p_s(Y4, Y3) & p_s(i_b, Y4)))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => (![Y7 : obj] : ~(p_s(Y6, Y7) & (?[Y8 : obj, Y9 : obj] : (p_r(Y7, Y8) & $false & p_r(Y7, Y9) & $false & (Y8 != Y9)))))))).
tff(ax_3, axiom, (![X10 : obj, V11 : dat] : ($false => ($true | dt_string(V11))))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj, Z34 : obj] : ((named(X12) & named(Y13) & ((?[Y14 : obj, Y15 : obj] : (p_s(Y14, X12) & (?[Y16 : obj] : (p_r(Y14, Y16) & $false)) & p_s(Y15, X12) & (?[Y17 : obj] : (p_r(Y15, Y17) & $false)) & (Y14 != Y15))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y18, X12) & (?[Y21 : obj] : (p_r(Y18, Y21) & $false)) & p_s(Y19, X12) & (?[Y22 : obj] : (p_r(Y19, Y22) & $false)) & p_s(Y20, X12) & (?[Y23 : obj] : (p_r(Y20, Y23) & $false))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & ((?[Y24 : obj, Y25 : obj] : (p_s(Y24, Y13) & (?[Y26 : obj] : (p_r(Y24, Y26) & $false)) & p_s(Y25, Y13) & (?[Y27 : obj] : (p_r(Y25, Y27) & $false)) & (Y24 != Y25))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y13) & (?[Y31 : obj] : (p_r(Y28, Y31) & $false)) & p_s(Y29, Y13) & (?[Y32 : obj] : (p_r(Y29, Y32) & $false)) & p_s(Y30, Y13) & (?[Y33 : obj] : (p_r(Y30, Y33) & $false))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & named(Z34) & $true & $true) => (X12 = Y13)))).
tff(ax_5, axiom, (![X35 : obj, Y36 : obj, Z37 : obj] : ((named(X35) & named(Y36) & (dp_d(X35, lit_int_1) | ((X35 = i_a) | (X35 = i_b))) & (dp_d(Y36, lit_int_1) | ((Y36 = i_a) | (Y36 = i_b))) & named(Z37) & p_r(X35, Z37) & p_r(Y36, Z37)) => (X35 = Y36)))).
tff(ax_6, axiom, ~(dp_d(i_b, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
