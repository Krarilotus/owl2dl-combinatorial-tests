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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(Y2, X1) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => ((?[Y5 : obj, Y6 : obj] : (p_r(X3, Y5) & (![Y7 : obj] : ($true => p_r(i_a, Y7))) & p_r(X3, Y6) & (![Y8 : obj] : ($true => p_r(i_a, Y8))) & (Y5 != Y6))) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(X3, Y9) & (![Y12 : obj] : ($true => p_r(i_a, Y12))) & p_r(X3, Y10) & (![Y13 : obj] : ($true => p_r(i_a, Y13))) & p_r(X3, Y11) & (![Y14 : obj] : ($true => p_r(i_a, Y14)))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))))))).
tff(ax_3, axiom, (![X15 : obj, Y16 : obj] : (p_s(Y16, X15) => ~(p_s(X15, Y16))))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj, Z19 : obj] : (($true & $true) => $true))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z22 : obj] : ((named(X20) & named(Y21) & $true & $true & named(Z22) & p_r(Z22, X20) & p_r(Z22, Y21)) => (X20 = Y21)))).
tff(ax_6, axiom, (![X23 : obj, Y24 : obj, Z65 : obj] : ((named(X23) & named(Y24) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y25, X23) & ((?[V27 : dat] : (dp_d(Y25, V27) & ((V27 = lit_int_0)))) & (![V28 : dat, V29 : dat] : ((dp_d(Y25, V28) & ((V28 = lit_int_0)) & dp_d(Y25, V29) & ((V29 = lit_int_0))) => ((V28 = V29))))) & p_s(Y26, X23) & ((?[V30 : dat] : (dp_d(Y26, V30) & ((V30 = lit_int_0)))) & (![V31 : dat, V32 : dat] : ((dp_d(Y26, V31) & ((V31 = lit_int_0)) & dp_d(Y26, V32) & ((V32 = lit_int_0))) => ((V31 = V32))))) & (Y25 != Y26))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y33, X23) & ((?[V36 : dat] : (dp_d(Y33, V36) & ((V36 = lit_int_0)))) & (![V37 : dat, V38 : dat] : ((dp_d(Y33, V37) & ((V37 = lit_int_0)) & dp_d(Y33, V38) & ((V38 = lit_int_0))) => ((V37 = V38))))) & p_s(Y34, X23) & ((?[V39 : dat] : (dp_d(Y34, V39) & ((V39 = lit_int_0)))) & (![V40 : dat, V41 : dat] : ((dp_d(Y34, V40) & ((V40 = lit_int_0)) & dp_d(Y34, V41) & ((V41 = lit_int_0))) => ((V40 = V41))))) & p_s(Y35, X23) & ((?[V42 : dat] : (dp_d(Y35, V42) & ((V42 = lit_int_0)))) & (![V43 : dat, V44 : dat] : ((dp_d(Y35, V43) & ((V43 = lit_int_0)) & dp_d(Y35, V44) & ((V44 = lit_int_0))) => ((V43 = V44)))))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & ((?[Y45 : obj, Y46 : obj] : (p_s(Y45, Y24) & ((?[V47 : dat] : (dp_d(Y45, V47) & ((V47 = lit_int_0)))) & (![V48 : dat, V49 : dat] : ((dp_d(Y45, V48) & ((V48 = lit_int_0)) & dp_d(Y45, V49) & ((V49 = lit_int_0))) => ((V48 = V49))))) & p_s(Y46, Y24) & ((?[V50 : dat] : (dp_d(Y46, V50) & ((V50 = lit_int_0)))) & (![V51 : dat, V52 : dat] : ((dp_d(Y46, V51) & ((V51 = lit_int_0)) & dp_d(Y46, V52) & ((V52 = lit_int_0))) => ((V51 = V52))))) & (Y45 != Y46))) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_s(Y53, Y24) & ((?[V56 : dat] : (dp_d(Y53, V56) & ((V56 = lit_int_0)))) & (![V57 : dat, V58 : dat] : ((dp_d(Y53, V57) & ((V57 = lit_int_0)) & dp_d(Y53, V58) & ((V58 = lit_int_0))) => ((V57 = V58))))) & p_s(Y54, Y24) & ((?[V59 : dat] : (dp_d(Y54, V59) & ((V59 = lit_int_0)))) & (![V60 : dat, V61 : dat] : ((dp_d(Y54, V60) & ((V60 = lit_int_0)) & dp_d(Y54, V61) & ((V61 = lit_int_0))) => ((V60 = V61))))) & p_s(Y55, Y24) & ((?[V62 : dat] : (dp_d(Y55, V62) & ((V62 = lit_int_0)))) & (![V63 : dat, V64 : dat] : ((dp_d(Y55, V63) & ((V63 = lit_int_0)) & dp_d(Y55, V64) & ((V64 = lit_int_0))) => ((V63 = V64)))))) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55))))) & named(Z65) & p_s(Z65, X23) & p_s(Z65, Y24)) => (X23 = Y24)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
