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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(Y3, X1) & (?[V6 : dat] : ($false & (dt_integer(V6) & dt_int_le0(V6)))) & p_s(Y4, X1) & (?[V7 : dat] : ($false & (dt_integer(V7) & dt_int_le0(V7)))) & p_s(Y5, X1) & (?[V8 : dat] : ($false & (dt_integer(V8) & dt_int_le0(V8))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X9 : obj] : ~(p_r(X9, X9)))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj, Z24 : obj] : ((named(X10) & named(Y11) & ((?[Y12 : obj] : (p_s(Y12, X10) & ($true & (![Y13 : obj] : ~(p_r(Y13, Y12) & c_B(Y13)))))) & (![Y14 : obj, Y15 : obj] : ((p_s(Y14, X10) & ($true & (![Y16 : obj] : ~(p_r(Y16, Y14) & c_B(Y16)))) & p_s(Y15, X10) & ($true & (![Y17 : obj] : ~(p_r(Y17, Y15) & c_B(Y17))))) => ((Y14 = Y15))))) & ((?[Y18 : obj] : (p_s(Y18, Y11) & ($true & (![Y19 : obj] : ~(p_r(Y19, Y18) & c_B(Y19)))))) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, Y11) & ($true & (![Y22 : obj] : ~(p_r(Y22, Y20) & c_B(Y22)))) & p_s(Y21, Y11) & ($true & (![Y23 : obj] : ~(p_r(Y23, Y21) & c_B(Y23))))) => ((Y20 = Y21))))) & named(Z24) & $true & $true) => (X10 = Y11)))).
tff(ax_4, axiom, (![X25 : obj, Y26 : obj, Z35 : obj, W36 : dat] : ((named(X25) & named(Y26) & ($true & (![Y27 : obj] : ~(p_r(Y27, X25) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y27) & $false & p_s(Y29, Y27) & $false & p_s(Y30, Y27) & $false) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))))) & ($true & (![Y31 : obj] : ~(p_r(Y31, Y26) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y32, Y31) & $false & p_s(Y33, Y31) & $false & p_s(Y34, Y31) & $false) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))))) & named(Z35) & p_r(Z35, X25) & p_r(Z35, Y26) & dp_d(X25, W36) & dp_d(Y26, W36)) => (X25 = Y26)))).
tff(ax_5, axiom, (![X37 : obj, Y38 : obj, Z51 : obj, W52 : dat] : ((named(X37) & named(Y38) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(X37, Y39) & (![Y42 : obj] : (p_r(Y42, Y39) => $false)) & p_r(X37, Y40) & (![Y43 : obj] : (p_r(Y43, Y40) => $false)) & p_r(X37, Y41) & (![Y44 : obj] : (p_r(Y44, Y41) => $false))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_r(Y38, Y45) & (![Y48 : obj] : (p_r(Y48, Y45) => $false)) & p_r(Y38, Y46) & (![Y49 : obj] : (p_r(Y49, Y46) => $false)) & p_r(Y38, Y47) & (![Y50 : obj] : (p_r(Y50, Y47) => $false))) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47)))) & named(Z51) & p_r(Z51, X37) & p_r(Z51, Y38) & dp_d(X37, W52) & dp_d(Y38, W52)) => (X37 = Y38)))).
tff(ax_6, axiom, (![X53 : obj, Y54 : obj, Z57 : obj] : ((named(X53) & named(Y54) & (![V55 : dat] : ~(dp_d(X53, V55) & (~((dt_integer(V55) & dt_int_ge1(V55)))))) & (![V56 : dat] : ~(dp_d(Y54, V56) & (~((dt_integer(V56) & dt_int_ge1(V56)))))) & named(Z57) & p_r(Z57, X53) & p_r(Z57, Y54)) => (X53 = Y54)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
