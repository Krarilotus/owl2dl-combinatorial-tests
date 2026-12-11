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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) <=> p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (p_s(i_a, X3) & $true)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($true => (?[Y7 : obj] : (p_r(Y7, Y6) & (?[V8 : dat] : ($false & (dt_integer(V8) & dt_int_ge1(V8))))))))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z71 : obj, W72 : dat] : ((named(X9) & named(Y10) & ((?[Y11 : obj, Y12 : obj] : (p_r(Y11, X9) & ((?[Y13 : obj, Y14 : obj] : (p_r(Y11, Y13) & $false & p_r(Y11, Y14) & $false & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y11, Y15) & $false & p_r(Y11, Y16) & $false & p_r(Y11, Y17) & $false) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & p_r(Y12, X9) & ((?[Y18 : obj, Y19 : obj] : (p_r(Y12, Y18) & $false & p_r(Y12, Y19) & $false & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y12, Y20) & $false & p_r(Y12, Y21) & $false & p_r(Y12, Y22) & $false) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & (Y11 != Y12))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, X9) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y23, Y26) & $false & p_r(Y23, Y27) & $false & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y23, Y28) & $false & p_r(Y23, Y29) & $false & p_r(Y23, Y30) & $false) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & p_r(Y24, X9) & ((?[Y31 : obj, Y32 : obj] : (p_r(Y24, Y31) & $false & p_r(Y24, Y32) & $false & (Y31 != Y32))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y24, Y33) & $false & p_r(Y24, Y34) & $false & p_r(Y24, Y35) & $false) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & p_r(Y25, X9) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y25, Y36) & $false & p_r(Y25, Y37) & $false & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y25, Y38) & $false & p_r(Y25, Y39) & $false & p_r(Y25, Y40) & $false) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40)))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & ((?[Y41 : obj, Y42 : obj] : (p_r(Y41, Y10) & ((?[Y43 : obj, Y44 : obj] : (p_r(Y41, Y43) & $false & p_r(Y41, Y44) & $false & (Y43 != Y44))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_r(Y41, Y45) & $false & p_r(Y41, Y46) & $false & p_r(Y41, Y47) & $false) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47))))) & p_r(Y42, Y10) & ((?[Y48 : obj, Y49 : obj] : (p_r(Y42, Y48) & $false & p_r(Y42, Y49) & $false & (Y48 != Y49))) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_r(Y42, Y50) & $false & p_r(Y42, Y51) & $false & p_r(Y42, Y52) & $false) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52))))) & (Y41 != Y42))) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_r(Y53, Y10) & ((?[Y56 : obj, Y57 : obj] : (p_r(Y53, Y56) & $false & p_r(Y53, Y57) & $false & (Y56 != Y57))) & (![Y58 : obj, Y59 : obj, Y60 : obj] : ((p_r(Y53, Y58) & $false & p_r(Y53, Y59) & $false & p_r(Y53, Y60) & $false) => ((Y58 = Y59) | (Y58 = Y60) | (Y59 = Y60))))) & p_r(Y54, Y10) & ((?[Y61 : obj, Y62 : obj] : (p_r(Y54, Y61) & $false & p_r(Y54, Y62) & $false & (Y61 != Y62))) & (![Y63 : obj, Y64 : obj, Y65 : obj] : ((p_r(Y54, Y63) & $false & p_r(Y54, Y64) & $false & p_r(Y54, Y65) & $false) => ((Y63 = Y64) | (Y63 = Y65) | (Y64 = Y65))))) & p_r(Y55, Y10) & ((?[Y66 : obj, Y67 : obj] : (p_r(Y55, Y66) & $false & p_r(Y55, Y67) & $false & (Y66 != Y67))) & (![Y68 : obj, Y69 : obj, Y70 : obj] : ((p_r(Y55, Y68) & $false & p_r(Y55, Y69) & $false & p_r(Y55, Y70) & $false) => ((Y68 = Y69) | (Y68 = Y70) | (Y69 = Y70)))))) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55))))) & named(Z71) & $true & $true & dp_d(X9, W72) & dp_d(Y10, W72)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X73 : obj, Y74 : obj, Z79 : obj] : ((named(X73) & named(Y74) & (?[Y75 : obj] : ($true & (?[V76 : dat] : ($false & (dt_integer(V76) & dt_int_ge1(V76)))))) & (?[Y77 : obj] : ($true & (?[V78 : dat] : ($false & (dt_integer(V78) & dt_int_ge1(V78)))))) & named(Z79) & $true & $true) => (X73 = Y74)))).
tff(ax_6, axiom, ((?[Y80 : obj, Y81 : obj] : (p_s(Y80, i_b) & ($true & (![Y82 : obj] : ~(p_s(Y82, Y80) & ((Y82 = i_a))))) & p_s(Y81, i_b) & ($true & (![Y83 : obj] : ~(p_s(Y83, Y81) & ((Y83 = i_a))))) & (Y80 != Y81))) & (![Y84 : obj, Y85 : obj, Y86 : obj] : ((p_s(Y84, i_b) & ($true & (![Y87 : obj] : ~(p_s(Y87, Y84) & ((Y87 = i_a))))) & p_s(Y85, i_b) & ($true & (![Y88 : obj] : ~(p_s(Y88, Y85) & ((Y88 = i_a))))) & p_s(Y86, i_b) & ($true & (![Y89 : obj] : ~(p_s(Y89, Y86) & ((Y89 = i_a)))))) => ((Y84 = Y85) | (Y84 = Y86) | (Y85 = Y86)))))).
