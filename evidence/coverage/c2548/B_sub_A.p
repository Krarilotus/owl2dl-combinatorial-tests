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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ((?[Y3 : obj, Y4 : obj] : (p_s(Y3, Y2) & (?[V5 : dat] : ($false & ((V5 = lit_int_0) | (V5 = lit_int_1)))) & p_s(Y4, Y2) & (?[V6 : dat] : ($false & ((V6 = lit_int_0) | (V6 = lit_int_1)))) & (Y3 != Y4))) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(Y7, Y2) & (?[V10 : dat] : ($false & ((V10 = lit_int_0) | (V10 = lit_int_1)))) & p_s(Y8, Y2) & (?[V11 : dat] : ($false & ((V11 = lit_int_0) | (V11 = lit_int_1)))) & p_s(Y9, Y2) & (?[V12 : dat] : ($false & ((V12 = lit_int_0) | (V12 = lit_int_1))))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
tff(ax_2, axiom, (![X13 : obj, Y14 : obj] : (p_r(Y14, X13) => ((?[Y15 : obj] : (p_s(Y15, Y14) & ((?[Y16 : obj] : (p_s(Y15, Y16) & $true)) & (![Y17 : obj, Y18 : obj] : ((p_s(Y15, Y17) & $true & p_s(Y15, Y18) & $true) => ((Y17 = Y18))))))) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y14) & ((?[Y21 : obj] : (p_s(Y19, Y21) & $true)) & (![Y22 : obj, Y23 : obj] : ((p_s(Y19, Y22) & $true & p_s(Y19, Y23) & $true) => ((Y22 = Y23))))) & p_s(Y20, Y14) & ((?[Y24 : obj] : (p_s(Y20, Y24) & $true)) & (![Y25 : obj, Y26 : obj] : ((p_s(Y20, Y25) & $true & p_s(Y20, Y26) & $true) => ((Y25 = Y26)))))) => ((Y19 = Y20)))))))).
tff(ax_3, axiom, (![X27 : obj, Y28 : obj, Z29 : obj] : (($true & $true) => $true))).
tff(ax_4, axiom, (![X30 : obj, V31 : dat] : ~(dp_d(X30, V31) & $false))).
tff(ax_5, axiom, (![X32 : obj, Y33 : obj, Z52 : obj] : ((named(X32) & named(Y33) & ((?[Y34 : obj] : (p_s(X32, Y34) & (![V35 : dat, V36 : dat] : ((dp_d(Y34, V35) & dt_string(V35) & dp_d(Y34, V36) & dt_string(V36)) => ((V35 = V36)))))) & (![Y37 : obj, Y38 : obj] : ((p_s(X32, Y37) & (![V39 : dat, V40 : dat] : ((dp_d(Y37, V39) & dt_string(V39) & dp_d(Y37, V40) & dt_string(V40)) => ((V39 = V40)))) & p_s(X32, Y38) & (![V41 : dat, V42 : dat] : ((dp_d(Y38, V41) & dt_string(V41) & dp_d(Y38, V42) & dt_string(V42)) => ((V41 = V42))))) => ((Y37 = Y38))))) & ((?[Y43 : obj] : (p_s(Y33, Y43) & (![V44 : dat, V45 : dat] : ((dp_d(Y43, V44) & dt_string(V44) & dp_d(Y43, V45) & dt_string(V45)) => ((V44 = V45)))))) & (![Y46 : obj, Y47 : obj] : ((p_s(Y33, Y46) & (![V48 : dat, V49 : dat] : ((dp_d(Y46, V48) & dt_string(V48) & dp_d(Y46, V49) & dt_string(V49)) => ((V48 = V49)))) & p_s(Y33, Y47) & (![V50 : dat, V51 : dat] : ((dp_d(Y47, V50) & dt_string(V50) & dp_d(Y47, V51) & dt_string(V51)) => ((V50 = V51))))) => ((Y46 = Y47))))) & named(Z52) & p_s(X32, Z52) & p_s(Y33, Z52)) => (X32 = Y33)))).
tff(ax_6, axiom, p_s(i_a, i_a)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
