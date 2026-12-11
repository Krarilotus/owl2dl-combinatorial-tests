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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (p_s(X1, X1) | $true)))).
tff(ax_2, axiom, (![X2 : obj] : ~(p_s(X2, X2) & $true))).
tff(ax_3, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => $true))).
tff(ax_4, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => p_s(X5, Y6)))).
tff(ax_5, axiom, (![X7 : obj, V8 : dat] : (dp_d(X7, V8) <=> $false))).
tff(ax_6, axiom, (![X9 : obj, Y10 : obj, Z71 : obj] : ((named(X9) & named(Y10) & ((?[Y11 : obj, Y12 : obj] : (p_s(X9, Y11) & ((?[V13 : dat, V14 : dat] : ($false & (dt_integer(V13) & dt_int_ge1(V13)) & $false & (dt_integer(V14) & dt_int_ge1(V14)) & (V13 != V14))) & (![V15 : dat, V16 : dat, V17 : dat] : (($false & (dt_integer(V15) & dt_int_ge1(V15)) & $false & (dt_integer(V16) & dt_int_ge1(V16)) & $false & (dt_integer(V17) & dt_int_ge1(V17))) => ((V15 = V16) | (V15 = V17) | (V16 = V17))))) & p_s(X9, Y12) & ((?[V18 : dat, V19 : dat] : ($false & (dt_integer(V18) & dt_int_ge1(V18)) & $false & (dt_integer(V19) & dt_int_ge1(V19)) & (V18 != V19))) & (![V20 : dat, V21 : dat, V22 : dat] : (($false & (dt_integer(V20) & dt_int_ge1(V20)) & $false & (dt_integer(V21) & dt_int_ge1(V21)) & $false & (dt_integer(V22) & dt_int_ge1(V22))) => ((V20 = V21) | (V20 = V22) | (V21 = V22))))) & (Y11 != Y12))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(X9, Y23) & ((?[V26 : dat, V27 : dat] : ($false & (dt_integer(V26) & dt_int_ge1(V26)) & $false & (dt_integer(V27) & dt_int_ge1(V27)) & (V26 != V27))) & (![V28 : dat, V29 : dat, V30 : dat] : (($false & (dt_integer(V28) & dt_int_ge1(V28)) & $false & (dt_integer(V29) & dt_int_ge1(V29)) & $false & (dt_integer(V30) & dt_int_ge1(V30))) => ((V28 = V29) | (V28 = V30) | (V29 = V30))))) & p_s(X9, Y24) & ((?[V31 : dat, V32 : dat] : ($false & (dt_integer(V31) & dt_int_ge1(V31)) & $false & (dt_integer(V32) & dt_int_ge1(V32)) & (V31 != V32))) & (![V33 : dat, V34 : dat, V35 : dat] : (($false & (dt_integer(V33) & dt_int_ge1(V33)) & $false & (dt_integer(V34) & dt_int_ge1(V34)) & $false & (dt_integer(V35) & dt_int_ge1(V35))) => ((V33 = V34) | (V33 = V35) | (V34 = V35))))) & p_s(X9, Y25) & ((?[V36 : dat, V37 : dat] : ($false & (dt_integer(V36) & dt_int_ge1(V36)) & $false & (dt_integer(V37) & dt_int_ge1(V37)) & (V36 != V37))) & (![V38 : dat, V39 : dat, V40 : dat] : (($false & (dt_integer(V38) & dt_int_ge1(V38)) & $false & (dt_integer(V39) & dt_int_ge1(V39)) & $false & (dt_integer(V40) & dt_int_ge1(V40))) => ((V38 = V39) | (V38 = V40) | (V39 = V40)))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & ((?[Y41 : obj, Y42 : obj] : (p_s(Y10, Y41) & ((?[V43 : dat, V44 : dat] : ($false & (dt_integer(V43) & dt_int_ge1(V43)) & $false & (dt_integer(V44) & dt_int_ge1(V44)) & (V43 != V44))) & (![V45 : dat, V46 : dat, V47 : dat] : (($false & (dt_integer(V45) & dt_int_ge1(V45)) & $false & (dt_integer(V46) & dt_int_ge1(V46)) & $false & (dt_integer(V47) & dt_int_ge1(V47))) => ((V45 = V46) | (V45 = V47) | (V46 = V47))))) & p_s(Y10, Y42) & ((?[V48 : dat, V49 : dat] : ($false & (dt_integer(V48) & dt_int_ge1(V48)) & $false & (dt_integer(V49) & dt_int_ge1(V49)) & (V48 != V49))) & (![V50 : dat, V51 : dat, V52 : dat] : (($false & (dt_integer(V50) & dt_int_ge1(V50)) & $false & (dt_integer(V51) & dt_int_ge1(V51)) & $false & (dt_integer(V52) & dt_int_ge1(V52))) => ((V50 = V51) | (V50 = V52) | (V51 = V52))))) & (Y41 != Y42))) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_s(Y10, Y53) & ((?[V56 : dat, V57 : dat] : ($false & (dt_integer(V56) & dt_int_ge1(V56)) & $false & (dt_integer(V57) & dt_int_ge1(V57)) & (V56 != V57))) & (![V58 : dat, V59 : dat, V60 : dat] : (($false & (dt_integer(V58) & dt_int_ge1(V58)) & $false & (dt_integer(V59) & dt_int_ge1(V59)) & $false & (dt_integer(V60) & dt_int_ge1(V60))) => ((V58 = V59) | (V58 = V60) | (V59 = V60))))) & p_s(Y10, Y54) & ((?[V61 : dat, V62 : dat] : ($false & (dt_integer(V61) & dt_int_ge1(V61)) & $false & (dt_integer(V62) & dt_int_ge1(V62)) & (V61 != V62))) & (![V63 : dat, V64 : dat, V65 : dat] : (($false & (dt_integer(V63) & dt_int_ge1(V63)) & $false & (dt_integer(V64) & dt_int_ge1(V64)) & $false & (dt_integer(V65) & dt_int_ge1(V65))) => ((V63 = V64) | (V63 = V65) | (V64 = V65))))) & p_s(Y10, Y55) & ((?[V66 : dat, V67 : dat] : ($false & (dt_integer(V66) & dt_int_ge1(V66)) & $false & (dt_integer(V67) & dt_int_ge1(V67)) & (V66 != V67))) & (![V68 : dat, V69 : dat, V70 : dat] : (($false & (dt_integer(V68) & dt_int_ge1(V68)) & $false & (dt_integer(V69) & dt_int_ge1(V69)) & $false & (dt_integer(V70) & dt_int_ge1(V70))) => ((V68 = V69) | (V68 = V70) | (V69 = V70)))))) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55))))) & named(Z71) & p_r(Z71, X9) & p_r(Z71, Y10)) => (X9 = Y10)))).
tff(ax_7, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
