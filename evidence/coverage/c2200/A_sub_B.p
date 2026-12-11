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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => (?[Y5 : obj, Y6 : obj] : (p_r(Y5, Y4) & (![Y7 : obj] : ~(p_s(Y5, Y7) & p_r(Y7, Y7))) & p_r(Y6, Y4) & (![Y8 : obj] : ~(p_s(Y6, Y8) & p_r(Y8, Y8))) & (Y5 != Y6)))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_r(Y10, X9) => (![V11 : dat, V12 : dat, V13 : dat] : ((dp_d(Y10, V11) & (~((dt_integer(V11) & dt_int_le0(V11)))) & dp_d(Y10, V12) & (~((dt_integer(V12) & dt_int_le0(V12)))) & dp_d(Y10, V13) & (~((dt_integer(V13) & dt_int_le0(V13))))) => ((V11 = V12) | (V11 = V13) | (V12 = V13))))))).
tff(ax_4, axiom, (![X14 : obj, V15 : dat] : ~(dp_d(X14, V15) & $false))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z36 : obj] : ((named(X16) & named(Y17) & ((?[Y18 : obj] : (p_s(Y18, X16) & (?[Y19 : obj, Y20 : obj] : (p_s(Y18, Y19) & $false & p_s(Y18, Y20) & $false & (Y19 != Y20))))) & (![Y21 : obj, Y22 : obj] : ((p_s(Y21, X16) & (?[Y23 : obj, Y24 : obj] : (p_s(Y21, Y23) & $false & p_s(Y21, Y24) & $false & (Y23 != Y24))) & p_s(Y22, X16) & (?[Y25 : obj, Y26 : obj] : (p_s(Y22, Y25) & $false & p_s(Y22, Y26) & $false & (Y25 != Y26)))) => ((Y21 = Y22))))) & ((?[Y27 : obj] : (p_s(Y27, Y17) & (?[Y28 : obj, Y29 : obj] : (p_s(Y27, Y28) & $false & p_s(Y27, Y29) & $false & (Y28 != Y29))))) & (![Y30 : obj, Y31 : obj] : ((p_s(Y30, Y17) & (?[Y32 : obj, Y33 : obj] : (p_s(Y30, Y32) & $false & p_s(Y30, Y33) & $false & (Y32 != Y33))) & p_s(Y31, Y17) & (?[Y34 : obj, Y35 : obj] : (p_s(Y31, Y34) & $false & p_s(Y31, Y35) & $false & (Y34 != Y35)))) => ((Y30 = Y31))))) & named(Z36) & p_s(Z36, X16) & p_s(Z36, Y17)) => (X16 = Y17)))).
tff(ax_6, axiom, (![X37 : obj, Y38 : obj, Z51 : obj] : ((named(X37) & named(Y38) & (?[Y39 : obj, Y40 : obj] : (p_r(Y39, X37) & (?[V41 : dat, V42 : dat] : ($false & ((V41 = lit_int_0)) & $false & ((V42 = lit_int_0)) & (V41 != V42))) & p_r(Y40, X37) & (?[V43 : dat, V44 : dat] : ($false & ((V43 = lit_int_0)) & $false & ((V44 = lit_int_0)) & (V43 != V44))) & (Y39 != Y40))) & (?[Y45 : obj, Y46 : obj] : (p_r(Y45, Y38) & (?[V47 : dat, V48 : dat] : ($false & ((V47 = lit_int_0)) & $false & ((V48 = lit_int_0)) & (V47 != V48))) & p_r(Y46, Y38) & (?[V49 : dat, V50 : dat] : ($false & ((V49 = lit_int_0)) & $false & ((V50 = lit_int_0)) & (V49 != V50))) & (Y45 != Y46))) & named(Z51) & p_r(X37, Z51) & p_r(Y38, Z51)) => (X37 = Y38)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
