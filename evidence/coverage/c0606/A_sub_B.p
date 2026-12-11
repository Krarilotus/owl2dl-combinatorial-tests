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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X2, X1) & $true) => $true))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) <=> $false))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z14 : obj, W15 : dat] : ((named(X6) & named(Y7) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(Y8, X6) & (~(((Y8 = i_a)))) & p_r(Y9, X6) & (~(((Y9 = i_a)))) & p_r(Y10, X6) & (~(((Y10 = i_a))))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y11, Y7) & (~(((Y11 = i_a)))) & p_r(Y12, Y7) & (~(((Y12 = i_a)))) & p_r(Y13, Y7) & (~(((Y13 = i_a))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))) & named(Z14) & p_s(Z14, X6) & p_s(Z14, Y7) & dp_d(X6, W15) & dp_d(Y7, W15)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X16 : obj, Y17 : obj, Z30 : obj] : ((named(X16) & named(Y17) & (![Y18 : obj, Y19 : obj] : ((p_s(X16, Y18) & (?[Y20 : obj, Y21 : obj] : (p_r(Y20, Y18) & p_r(i_b, Y20) & p_r(Y21, Y18) & p_r(i_b, Y21) & (Y20 != Y21))) & p_s(X16, Y19) & (?[Y22 : obj, Y23 : obj] : (p_r(Y22, Y19) & p_r(i_b, Y22) & p_r(Y23, Y19) & p_r(i_b, Y23) & (Y22 != Y23)))) => ((Y18 = Y19)))) & (![Y24 : obj, Y25 : obj] : ((p_s(Y17, Y24) & (?[Y26 : obj, Y27 : obj] : (p_r(Y26, Y24) & p_r(i_b, Y26) & p_r(Y27, Y24) & p_r(i_b, Y27) & (Y26 != Y27))) & p_s(Y17, Y25) & (?[Y28 : obj, Y29 : obj] : (p_r(Y28, Y25) & p_r(i_b, Y28) & p_r(Y29, Y25) & p_r(i_b, Y29) & (Y28 != Y29)))) => ((Y24 = Y25)))) & named(Z30) & p_r(Z30, X16) & p_r(Z30, Y17)) => (X16 = Y17)))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z93 : obj, W94 : dat] : ((named(X31) & named(Y32) & ((?[Y33 : obj, Y34 : obj] : (p_s(X31, Y33) & ((?[V35 : dat, V36 : dat] : ($false & ((V35 = lit_int_0)) & $false & ((V36 = lit_int_0)) & (V35 != V36))) & (![V37 : dat, V38 : dat, V39 : dat] : (($false & ((V37 = lit_int_0)) & $false & ((V38 = lit_int_0)) & $false & ((V39 = lit_int_0))) => ((V37 = V38) | (V37 = V39) | (V38 = V39))))) & p_s(X31, Y34) & ((?[V40 : dat, V41 : dat] : ($false & ((V40 = lit_int_0)) & $false & ((V41 = lit_int_0)) & (V40 != V41))) & (![V42 : dat, V43 : dat, V44 : dat] : (($false & ((V42 = lit_int_0)) & $false & ((V43 = lit_int_0)) & $false & ((V44 = lit_int_0))) => ((V42 = V43) | (V42 = V44) | (V43 = V44))))) & (Y33 != Y34))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_s(X31, Y45) & ((?[V48 : dat, V49 : dat] : ($false & ((V48 = lit_int_0)) & $false & ((V49 = lit_int_0)) & (V48 != V49))) & (![V50 : dat, V51 : dat, V52 : dat] : (($false & ((V50 = lit_int_0)) & $false & ((V51 = lit_int_0)) & $false & ((V52 = lit_int_0))) => ((V50 = V51) | (V50 = V52) | (V51 = V52))))) & p_s(X31, Y46) & ((?[V53 : dat, V54 : dat] : ($false & ((V53 = lit_int_0)) & $false & ((V54 = lit_int_0)) & (V53 != V54))) & (![V55 : dat, V56 : dat, V57 : dat] : (($false & ((V55 = lit_int_0)) & $false & ((V56 = lit_int_0)) & $false & ((V57 = lit_int_0))) => ((V55 = V56) | (V55 = V57) | (V56 = V57))))) & p_s(X31, Y47) & ((?[V58 : dat, V59 : dat] : ($false & ((V58 = lit_int_0)) & $false & ((V59 = lit_int_0)) & (V58 != V59))) & (![V60 : dat, V61 : dat, V62 : dat] : (($false & ((V60 = lit_int_0)) & $false & ((V61 = lit_int_0)) & $false & ((V62 = lit_int_0))) => ((V60 = V61) | (V60 = V62) | (V61 = V62)))))) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47))))) & ((?[Y63 : obj, Y64 : obj] : (p_s(Y32, Y63) & ((?[V65 : dat, V66 : dat] : ($false & ((V65 = lit_int_0)) & $false & ((V66 = lit_int_0)) & (V65 != V66))) & (![V67 : dat, V68 : dat, V69 : dat] : (($false & ((V67 = lit_int_0)) & $false & ((V68 = lit_int_0)) & $false & ((V69 = lit_int_0))) => ((V67 = V68) | (V67 = V69) | (V68 = V69))))) & p_s(Y32, Y64) & ((?[V70 : dat, V71 : dat] : ($false & ((V70 = lit_int_0)) & $false & ((V71 = lit_int_0)) & (V70 != V71))) & (![V72 : dat, V73 : dat, V74 : dat] : (($false & ((V72 = lit_int_0)) & $false & ((V73 = lit_int_0)) & $false & ((V74 = lit_int_0))) => ((V72 = V73) | (V72 = V74) | (V73 = V74))))) & (Y63 != Y64))) & (![Y75 : obj, Y76 : obj, Y77 : obj] : ((p_s(Y32, Y75) & ((?[V78 : dat, V79 : dat] : ($false & ((V78 = lit_int_0)) & $false & ((V79 = lit_int_0)) & (V78 != V79))) & (![V80 : dat, V81 : dat, V82 : dat] : (($false & ((V80 = lit_int_0)) & $false & ((V81 = lit_int_0)) & $false & ((V82 = lit_int_0))) => ((V80 = V81) | (V80 = V82) | (V81 = V82))))) & p_s(Y32, Y76) & ((?[V83 : dat, V84 : dat] : ($false & ((V83 = lit_int_0)) & $false & ((V84 = lit_int_0)) & (V83 != V84))) & (![V85 : dat, V86 : dat, V87 : dat] : (($false & ((V85 = lit_int_0)) & $false & ((V86 = lit_int_0)) & $false & ((V87 = lit_int_0))) => ((V85 = V86) | (V85 = V87) | (V86 = V87))))) & p_s(Y32, Y77) & ((?[V88 : dat, V89 : dat] : ($false & ((V88 = lit_int_0)) & $false & ((V89 = lit_int_0)) & (V88 != V89))) & (![V90 : dat, V91 : dat, V92 : dat] : (($false & ((V90 = lit_int_0)) & $false & ((V91 = lit_int_0)) & $false & ((V92 = lit_int_0))) => ((V90 = V91) | (V90 = V92) | (V91 = V92)))))) => ((Y75 = Y76) | (Y75 = Y77) | (Y76 = Y77))))) & named(Z93) & p_s(Z93, X31) & p_s(Z93, Y32) & dp_d(X31, W94) & dp_d(Y32, W94)) => (X31 = Y32)))).
tff(ax_6, axiom, (![X95 : obj, Y96 : obj, Z97 : obj, W98 : dat] : ((named(X95) & named(Y96) & ($false | ((X95 = i_b))) & ($false | ((Y96 = i_b))) & named(Z97) & p_r(X95, Z97) & p_r(Y96, Z97) & dp_d(X95, W98) & dp_d(Y96, W98)) => (X95 = Y96)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
