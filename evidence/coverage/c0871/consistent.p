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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj] : ($true => ((?[Y4 : obj, Y5 : obj] : (p_r(Y4, Y3) & $false & p_r(Y5, Y3) & $false & (Y4 != Y5))) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, Y3) & $false & p_r(Y7, Y3) & $false & p_r(Y8, Y3) & $false) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))))))))).
tff(ax_2, axiom, (![X9 : obj] : p_r(X9, X9))).
tff(ax_3, axiom, (![X10 : obj, V11 : dat] : ($false => ((?[Y12 : obj, Y13 : obj] : (p_s(X10, Y12) & ((?[Y14 : obj, Y15 : obj] : (p_r(Y12, Y14) & $false & p_r(Y12, Y15) & $false & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y12, Y16) & $false & p_r(Y12, Y17) & $false & p_r(Y12, Y18) & $false) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) & p_s(X10, Y13) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y13, Y19) & $false & p_r(Y13, Y20) & $false & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y13, Y21) & $false & p_r(Y13, Y22) & $false & p_r(Y13, Y23) & $false) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & (Y12 != Y13))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(X10, Y24) & ((?[Y27 : obj, Y28 : obj] : (p_r(Y24, Y27) & $false & p_r(Y24, Y28) & $false & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y24, Y29) & $false & p_r(Y24, Y30) & $false & p_r(Y24, Y31) & $false) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) & p_s(X10, Y25) & ((?[Y32 : obj, Y33 : obj] : (p_r(Y25, Y32) & $false & p_r(Y25, Y33) & $false & (Y32 != Y33))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y25, Y34) & $false & p_r(Y25, Y35) & $false & p_r(Y25, Y36) & $false) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) & p_s(X10, Y26) & ((?[Y37 : obj, Y38 : obj] : (p_r(Y26, Y37) & $false & p_r(Y26, Y38) & $false & (Y37 != Y38))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y26, Y39) & $false & p_r(Y26, Y40) & $false & p_r(Y26, Y41) & $false) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))))))).
tff(ax_4, axiom, (![X42 : obj, V43 : dat] : ($false => ((dt_integer(V43) & dt_int_ge1(V43)) & $true)))).
tff(ax_5, axiom, (![X44 : obj, V45 : dat, V46 : dat] : (($false & $false) => (V45 = V46)))).
tff(ax_6, axiom, (![X47 : obj, Y48 : obj, Z73 : obj, W74 : dat] : ((named(X47) & named(Y48) & ((?[Y49 : obj] : (p_s(X47, Y49) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_r(Y49, Y50) & p_s(Y50, Y50) & p_r(Y49, Y51) & p_s(Y51, Y51) & p_r(Y49, Y52) & p_s(Y52, Y52)) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52)))))) & (![Y53 : obj, Y54 : obj] : ((p_s(X47, Y53) & (![Y55 : obj, Y56 : obj, Y57 : obj] : ((p_r(Y53, Y55) & p_s(Y55, Y55) & p_r(Y53, Y56) & p_s(Y56, Y56) & p_r(Y53, Y57) & p_s(Y57, Y57)) => ((Y55 = Y56) | (Y55 = Y57) | (Y56 = Y57)))) & p_s(X47, Y54) & (![Y58 : obj, Y59 : obj, Y60 : obj] : ((p_r(Y54, Y58) & p_s(Y58, Y58) & p_r(Y54, Y59) & p_s(Y59, Y59) & p_r(Y54, Y60) & p_s(Y60, Y60)) => ((Y58 = Y59) | (Y58 = Y60) | (Y59 = Y60))))) => ((Y53 = Y54))))) & ((?[Y61 : obj] : (p_s(Y48, Y61) & (![Y62 : obj, Y63 : obj, Y64 : obj] : ((p_r(Y61, Y62) & p_s(Y62, Y62) & p_r(Y61, Y63) & p_s(Y63, Y63) & p_r(Y61, Y64) & p_s(Y64, Y64)) => ((Y62 = Y63) | (Y62 = Y64) | (Y63 = Y64)))))) & (![Y65 : obj, Y66 : obj] : ((p_s(Y48, Y65) & (![Y67 : obj, Y68 : obj, Y69 : obj] : ((p_r(Y65, Y67) & p_s(Y67, Y67) & p_r(Y65, Y68) & p_s(Y68, Y68) & p_r(Y65, Y69) & p_s(Y69, Y69)) => ((Y67 = Y68) | (Y67 = Y69) | (Y68 = Y69)))) & p_s(Y48, Y66) & (![Y70 : obj, Y71 : obj, Y72 : obj] : ((p_r(Y66, Y70) & p_s(Y70, Y70) & p_r(Y66, Y71) & p_s(Y71, Y71) & p_r(Y66, Y72) & p_s(Y72, Y72)) => ((Y70 = Y71) | (Y70 = Y72) | (Y71 = Y72))))) => ((Y65 = Y66))))) & named(Z73) & p_r(X47, Z73) & p_r(Y48, Z73) & dp_d(X47, W74) & dp_d(Y48, W74)) => (X47 = Y48)))).
