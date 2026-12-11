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
tff(ax_1, axiom, (![X1 : obj] : ~(((?[Y2 : obj] : (p_r(Y2, X1) & $false)) & (![Y3 : obj, Y4 : obj] : ((p_r(Y3, X1) & $false & p_r(Y4, X1) & $false) => ((Y3 = Y4))))) & p_s(X1, X1)))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => ((?[Y7 : obj, Y8 : obj] : (p_r(Y7, Y6) & ((?[Y9 : obj] : (p_s(Y7, Y9) & p_r(i_a, Y9))) & (![Y10 : obj, Y11 : obj] : ((p_s(Y7, Y10) & p_r(i_a, Y10) & p_s(Y7, Y11) & p_r(i_a, Y11)) => ((Y10 = Y11))))) & p_r(Y8, Y6) & ((?[Y12 : obj] : (p_s(Y8, Y12) & p_r(i_a, Y12))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y8, Y13) & p_r(i_a, Y13) & p_s(Y8, Y14) & p_r(i_a, Y14)) => ((Y13 = Y14))))) & (Y7 != Y8))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, Y6) & ((?[Y18 : obj] : (p_s(Y15, Y18) & p_r(i_a, Y18))) & (![Y19 : obj, Y20 : obj] : ((p_s(Y15, Y19) & p_r(i_a, Y19) & p_s(Y15, Y20) & p_r(i_a, Y20)) => ((Y19 = Y20))))) & p_r(Y16, Y6) & ((?[Y21 : obj] : (p_s(Y16, Y21) & p_r(i_a, Y21))) & (![Y22 : obj, Y23 : obj] : ((p_s(Y16, Y22) & p_r(i_a, Y22) & p_s(Y16, Y23) & p_r(i_a, Y23)) => ((Y22 = Y23))))) & p_r(Y17, Y6) & ((?[Y24 : obj] : (p_s(Y17, Y24) & p_r(i_a, Y24))) & (![Y25 : obj, Y26 : obj] : ((p_s(Y17, Y25) & p_r(i_a, Y25) & p_s(Y17, Y26) & p_r(i_a, Y26)) => ((Y25 = Y26)))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
tff(ax_3, axiom, (![X27 : obj, V28 : dat, V29 : dat] : (($false & $false) => (V28 = V29)))).
tff(ax_4, axiom, (![V30 : dat] : (dt_def_dt(V30) <=> (((V30 = lit_int_0)) | (dt_integer(V30) & dt_int_le0(V30)))))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z39 : obj, W40 : dat] : ((named(X31) & named(Y32) & (![Y33 : obj] : ($false => (?[Y34 : obj, Y35 : obj] : (p_s(Y33, Y34) & p_r(i_b, Y34) & p_s(Y33, Y35) & p_r(i_b, Y35) & (Y34 != Y35))))) & (![Y36 : obj] : ($false => (?[Y37 : obj, Y38 : obj] : (p_s(Y36, Y37) & p_r(i_b, Y37) & p_s(Y36, Y38) & p_r(i_b, Y38) & (Y37 != Y38))))) & named(Z39) & p_r(Z39, X31) & p_r(Z39, Y32) & dp_d(X31, W40) & dp_d(Y32, W40)) => (X31 = Y32)))).
tff(ax_6, axiom, (![X41 : obj, Y42 : obj, Z47 : obj] : ((named(X41) & named(Y42) & (~((?[Y43 : obj, Y44 : obj] : (p_r(X41, Y43) & p_s(Y43, Y43) & p_r(X41, Y44) & p_s(Y44, Y44) & (Y43 != Y44))))) & (~((?[Y45 : obj, Y46 : obj] : (p_r(Y42, Y45) & p_s(Y45, Y45) & p_r(Y42, Y46) & p_s(Y46, Y46) & (Y45 != Y46))))) & named(Z47) & p_r(Z47, X41) & p_r(Z47, Y42)) => (X41 = Y42)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
