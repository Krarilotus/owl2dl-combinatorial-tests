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
tff(ax_1, axiom, (![X1 : obj] : (((?[V2 : dat, V3 : dat] : ($false & ((V2 = lit_int_0)) & $false & ((V3 = lit_int_0)) & (V2 != V3))) & (![V4 : dat, V5 : dat, V6 : dat] : (($false & ((V4 = lit_int_0)) & $false & ((V5 = lit_int_0)) & $false & ((V6 = lit_int_0))) => ((V4 = V5) | (V4 = V6) | (V5 = V6))))) <=> ((X1 = i_a) | (X1 = i_b))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_r(X7, Y8) => (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_s(Y9, Y8) & ((?[Y12 : obj] : (p_r(Y12, Y9) & ((Y12 = i_b)))) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, Y9) & ((Y13 = i_b)) & p_r(Y14, Y9) & ((Y14 = i_b))) => ((Y13 = Y14))))) & p_s(Y10, Y8) & ((?[Y15 : obj] : (p_r(Y15, Y10) & ((Y15 = i_b)))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, Y10) & ((Y16 = i_b)) & p_r(Y17, Y10) & ((Y17 = i_b))) => ((Y16 = Y17))))) & p_s(Y11, Y8) & ((?[Y18 : obj] : (p_r(Y18, Y11) & ((Y18 = i_b)))) & (![Y19 : obj, Y20 : obj] : ((p_r(Y19, Y11) & ((Y19 = i_b)) & p_r(Y20, Y11) & ((Y20 = i_b))) => ((Y19 = Y20)))))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))))).
tff(ax_3, axiom, (![X21 : obj, Y22 : obj, Y23 : obj] : ((p_r(X21, Y22) & p_r(X21, Y23)) => (Y22 = Y23)))).
tff(ax_4, axiom, (![X24 : obj, V25 : dat] : ($false => ((?[V26 : dat] : (dp_d(X24, V26) & (~(dt_string(V26))))) & (![V27 : dat, V28 : dat] : ((dp_d(X24, V27) & (~(dt_string(V27))) & dp_d(X24, V28) & (~(dt_string(V28)))) => ((V27 = V28)))))))).
tff(ax_5, axiom, (![X29 : obj, Y30 : obj, Z67 : obj, W68 : dat] : ((named(X29) & named(Y30) & ((?[Y31 : obj] : (p_s(X29, Y31) & ((?[Y32 : obj, Y33 : obj] : (p_r(Y32, Y31) & ((Y32 = i_a) | (Y32 = i_b)) & p_r(Y33, Y31) & ((Y33 = i_a) | (Y33 = i_b)) & (Y32 != Y33))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y34, Y31) & ((Y34 = i_a) | (Y34 = i_b)) & p_r(Y35, Y31) & ((Y35 = i_a) | (Y35 = i_b)) & p_r(Y36, Y31) & ((Y36 = i_a) | (Y36 = i_b))) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))))) & (![Y37 : obj, Y38 : obj] : ((p_s(X29, Y37) & ((?[Y39 : obj, Y40 : obj] : (p_r(Y39, Y37) & ((Y39 = i_a) | (Y39 = i_b)) & p_r(Y40, Y37) & ((Y40 = i_a) | (Y40 = i_b)) & (Y39 != Y40))) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_r(Y41, Y37) & ((Y41 = i_a) | (Y41 = i_b)) & p_r(Y42, Y37) & ((Y42 = i_a) | (Y42 = i_b)) & p_r(Y43, Y37) & ((Y43 = i_a) | (Y43 = i_b))) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43))))) & p_s(X29, Y38) & ((?[Y44 : obj, Y45 : obj] : (p_r(Y44, Y38) & ((Y44 = i_a) | (Y44 = i_b)) & p_r(Y45, Y38) & ((Y45 = i_a) | (Y45 = i_b)) & (Y44 != Y45))) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_r(Y46, Y38) & ((Y46 = i_a) | (Y46 = i_b)) & p_r(Y47, Y38) & ((Y47 = i_a) | (Y47 = i_b)) & p_r(Y48, Y38) & ((Y48 = i_a) | (Y48 = i_b))) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48)))))) => ((Y37 = Y38))))) & ((?[Y49 : obj] : (p_s(Y30, Y49) & ((?[Y50 : obj, Y51 : obj] : (p_r(Y50, Y49) & ((Y50 = i_a) | (Y50 = i_b)) & p_r(Y51, Y49) & ((Y51 = i_a) | (Y51 = i_b)) & (Y50 != Y51))) & (![Y52 : obj, Y53 : obj, Y54 : obj] : ((p_r(Y52, Y49) & ((Y52 = i_a) | (Y52 = i_b)) & p_r(Y53, Y49) & ((Y53 = i_a) | (Y53 = i_b)) & p_r(Y54, Y49) & ((Y54 = i_a) | (Y54 = i_b))) => ((Y52 = Y53) | (Y52 = Y54) | (Y53 = Y54))))))) & (![Y55 : obj, Y56 : obj] : ((p_s(Y30, Y55) & ((?[Y57 : obj, Y58 : obj] : (p_r(Y57, Y55) & ((Y57 = i_a) | (Y57 = i_b)) & p_r(Y58, Y55) & ((Y58 = i_a) | (Y58 = i_b)) & (Y57 != Y58))) & (![Y59 : obj, Y60 : obj, Y61 : obj] : ((p_r(Y59, Y55) & ((Y59 = i_a) | (Y59 = i_b)) & p_r(Y60, Y55) & ((Y60 = i_a) | (Y60 = i_b)) & p_r(Y61, Y55) & ((Y61 = i_a) | (Y61 = i_b))) => ((Y59 = Y60) | (Y59 = Y61) | (Y60 = Y61))))) & p_s(Y30, Y56) & ((?[Y62 : obj, Y63 : obj] : (p_r(Y62, Y56) & ((Y62 = i_a) | (Y62 = i_b)) & p_r(Y63, Y56) & ((Y63 = i_a) | (Y63 = i_b)) & (Y62 != Y63))) & (![Y64 : obj, Y65 : obj, Y66 : obj] : ((p_r(Y64, Y56) & ((Y64 = i_a) | (Y64 = i_b)) & p_r(Y65, Y56) & ((Y65 = i_a) | (Y65 = i_b)) & p_r(Y66, Y56) & ((Y66 = i_a) | (Y66 = i_b))) => ((Y64 = Y65) | (Y64 = Y66) | (Y65 = Y66)))))) => ((Y55 = Y56))))) & named(Z67) & p_r(Z67, X29) & p_r(Z67, Y30) & dp_d(X29, W68) & dp_d(Y30, W68)) => (X29 = Y30)))).
tff(ax_6, axiom, ~($true)).
