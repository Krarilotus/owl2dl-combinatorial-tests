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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (?[Y3 : obj, Y4 : obj] : (p_s(Y3, Y2) & (?[Y5 : obj] : (p_r(Y3, Y5) & $true)) & p_s(Y4, Y2) & (?[Y6 : obj] : (p_r(Y4, Y6) & $true)) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => p_s(Y8, X7)))).
tff(ax_3, axiom, (![X9 : obj, V10 : dat] : ($false => ($true | dt_string(V10))))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z73 : obj, W74 : dat] : ((named(X11) & named(Y12) & ((?[Y13 : obj, Y14 : obj] : (p_r(X11, Y13) & ((?[Y15 : obj, Y16 : obj] : (p_s(Y13, Y15) & p_r(i_a, Y15) & p_s(Y13, Y16) & p_r(i_a, Y16) & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y13, Y17) & p_r(i_a, Y17) & p_s(Y13, Y18) & p_r(i_a, Y18) & p_s(Y13, Y19) & p_r(i_a, Y19)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & p_r(X11, Y14) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y14, Y20) & p_r(i_a, Y20) & p_s(Y14, Y21) & p_r(i_a, Y21) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y14, Y22) & p_r(i_a, Y22) & p_s(Y14, Y23) & p_r(i_a, Y23) & p_s(Y14, Y24) & p_r(i_a, Y24)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & (Y13 != Y14))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(X11, Y25) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y25, Y28) & p_r(i_a, Y28) & p_s(Y25, Y29) & p_r(i_a, Y29) & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y25, Y30) & p_r(i_a, Y30) & p_s(Y25, Y31) & p_r(i_a, Y31) & p_s(Y25, Y32) & p_r(i_a, Y32)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & p_r(X11, Y26) & ((?[Y33 : obj, Y34 : obj] : (p_s(Y26, Y33) & p_r(i_a, Y33) & p_s(Y26, Y34) & p_r(i_a, Y34) & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y26, Y35) & p_r(i_a, Y35) & p_s(Y26, Y36) & p_r(i_a, Y36) & p_s(Y26, Y37) & p_r(i_a, Y37)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & p_r(X11, Y27) & ((?[Y38 : obj, Y39 : obj] : (p_s(Y27, Y38) & p_r(i_a, Y38) & p_s(Y27, Y39) & p_r(i_a, Y39) & (Y38 != Y39))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(Y27, Y40) & p_r(i_a, Y40) & p_s(Y27, Y41) & p_r(i_a, Y41) & p_s(Y27, Y42) & p_r(i_a, Y42)) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42)))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & ((?[Y43 : obj, Y44 : obj] : (p_r(Y12, Y43) & ((?[Y45 : obj, Y46 : obj] : (p_s(Y43, Y45) & p_r(i_a, Y45) & p_s(Y43, Y46) & p_r(i_a, Y46) & (Y45 != Y46))) & (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_s(Y43, Y47) & p_r(i_a, Y47) & p_s(Y43, Y48) & p_r(i_a, Y48) & p_s(Y43, Y49) & p_r(i_a, Y49)) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49))))) & p_r(Y12, Y44) & ((?[Y50 : obj, Y51 : obj] : (p_s(Y44, Y50) & p_r(i_a, Y50) & p_s(Y44, Y51) & p_r(i_a, Y51) & (Y50 != Y51))) & (![Y52 : obj, Y53 : obj, Y54 : obj] : ((p_s(Y44, Y52) & p_r(i_a, Y52) & p_s(Y44, Y53) & p_r(i_a, Y53) & p_s(Y44, Y54) & p_r(i_a, Y54)) => ((Y52 = Y53) | (Y52 = Y54) | (Y53 = Y54))))) & (Y43 != Y44))) & (![Y55 : obj, Y56 : obj, Y57 : obj] : ((p_r(Y12, Y55) & ((?[Y58 : obj, Y59 : obj] : (p_s(Y55, Y58) & p_r(i_a, Y58) & p_s(Y55, Y59) & p_r(i_a, Y59) & (Y58 != Y59))) & (![Y60 : obj, Y61 : obj, Y62 : obj] : ((p_s(Y55, Y60) & p_r(i_a, Y60) & p_s(Y55, Y61) & p_r(i_a, Y61) & p_s(Y55, Y62) & p_r(i_a, Y62)) => ((Y60 = Y61) | (Y60 = Y62) | (Y61 = Y62))))) & p_r(Y12, Y56) & ((?[Y63 : obj, Y64 : obj] : (p_s(Y56, Y63) & p_r(i_a, Y63) & p_s(Y56, Y64) & p_r(i_a, Y64) & (Y63 != Y64))) & (![Y65 : obj, Y66 : obj, Y67 : obj] : ((p_s(Y56, Y65) & p_r(i_a, Y65) & p_s(Y56, Y66) & p_r(i_a, Y66) & p_s(Y56, Y67) & p_r(i_a, Y67)) => ((Y65 = Y66) | (Y65 = Y67) | (Y66 = Y67))))) & p_r(Y12, Y57) & ((?[Y68 : obj, Y69 : obj] : (p_s(Y57, Y68) & p_r(i_a, Y68) & p_s(Y57, Y69) & p_r(i_a, Y69) & (Y68 != Y69))) & (![Y70 : obj, Y71 : obj, Y72 : obj] : ((p_s(Y57, Y70) & p_r(i_a, Y70) & p_s(Y57, Y71) & p_r(i_a, Y71) & p_s(Y57, Y72) & p_r(i_a, Y72)) => ((Y70 = Y71) | (Y70 = Y72) | (Y71 = Y72)))))) => ((Y55 = Y56) | (Y55 = Y57) | (Y56 = Y57))))) & named(Z73) & $true & $true & dp_d(X11, W74) & dp_d(Y12, W74)) => (X11 = Y12)))).
tff(ax_5, axiom, (![X75 : obj, Y76 : obj, Z77 : obj, W78 : dat] : ((named(X75) & named(Y76) & (dp_d(X75, lit_int_1) & ((X75 = i_b))) & (dp_d(Y76, lit_int_1) & ((Y76 = i_b))) & named(Z77) & p_r(Z77, X75) & p_r(Z77, Y76) & dp_d(X75, W78) & dp_d(Y76, W78)) => (X75 = Y76)))).
tff(ax_6, axiom, ((?[Y79 : obj] : (p_s(Y79, i_a) & ((?[Y80 : obj] : (p_r(Y80, Y79) & $false)) & (![Y81 : obj, Y82 : obj] : ((p_r(Y81, Y79) & $false & p_r(Y82, Y79) & $false) => ((Y81 = Y82))))))) & (![Y83 : obj, Y84 : obj] : ((p_s(Y83, i_a) & ((?[Y85 : obj] : (p_r(Y85, Y83) & $false)) & (![Y86 : obj, Y87 : obj] : ((p_r(Y86, Y83) & $false & p_r(Y87, Y83) & $false) => ((Y86 = Y87))))) & p_s(Y84, i_a) & ((?[Y88 : obj] : (p_r(Y88, Y84) & $false)) & (![Y89 : obj, Y90 : obj] : ((p_r(Y89, Y84) & $false & p_r(Y90, Y84) & $false) => ((Y89 = Y90)))))) => ((Y83 = Y84)))))).
