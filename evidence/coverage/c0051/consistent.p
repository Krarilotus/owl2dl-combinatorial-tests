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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj] : ~((![Y2 : obj] : ($false => p_s(Y2, Y2))) & $true))).
tff(ax_2, axiom, (![V3 : dat] : (dt_def_dt(V3) <=> (((V3 = lit_int_1)) & $true)))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj, W18 : dat] : ((named(X4) & named(Y5) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y6, X4) & (![Y9 : obj] : ($true => $false)) & p_s(Y7, X4) & (![Y10 : obj] : ($true => $false)) & p_s(Y8, X4) & (![Y11 : obj] : ($true => $false))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y5) & (![Y15 : obj] : ($true => $false)) & p_s(Y13, Y5) & (![Y16 : obj] : ($true => $false)) & p_s(Y14, Y5) & (![Y17 : obj] : ($true => $false))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & dp_d(X4, W18) & dp_d(Y5, W18)) => (X4 = Y5)))).
tff(ax_4, axiom, (![X19 : obj, Y20 : obj, Z33 : obj, W34 : dat] : ((named(X19) & named(Y20) & (![Y21 : obj] : (p_s(Y21, X19) => ((?[Y22 : obj, Y23 : obj] : (p_r(Y21, Y22) & ((Y22 = i_b)) & p_r(Y21, Y23) & ((Y23 = i_b)) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y21, Y24) & ((Y24 = i_b)) & p_r(Y21, Y25) & ((Y25 = i_b)) & p_r(Y21, Y26) & ((Y26 = i_b))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))))) & (![Y27 : obj] : (p_s(Y27, Y20) => ((?[Y28 : obj, Y29 : obj] : (p_r(Y27, Y28) & ((Y28 = i_b)) & p_r(Y27, Y29) & ((Y29 = i_b)) & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y27, Y30) & ((Y30 = i_b)) & p_r(Y27, Y31) & ((Y31 = i_b)) & p_r(Y27, Y32) & ((Y32 = i_b))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))))) & named(Z33) & p_r(Z33, X19) & p_r(Z33, Y20) & dp_d(X19, W34) & dp_d(Y20, W34)) => (X19 = Y20)))).
tff(ax_5, axiom, (![X35 : obj, Y36 : obj, Z41 : obj, W42 : dat] : ((named(X35) & named(Y36) & ($true & (![Y37 : obj] : ~(p_s(Y37, X35) & ($true & (![Y38 : obj] : ~(p_s(Y37, Y38) & p_r(Y38, i_b))))))) & ($true & (![Y39 : obj] : ~(p_s(Y39, Y36) & ($true & (![Y40 : obj] : ~(p_s(Y39, Y40) & p_r(Y40, i_b))))))) & named(Z41) & p_s(X35, Z41) & p_s(Y36, Z41) & dp_d(X35, W42) & dp_d(Y36, W42)) => (X35 = Y36)))).
tff(ax_6, axiom, ~($false)).
