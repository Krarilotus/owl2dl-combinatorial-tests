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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (![Y3 : obj] : ~(p_r(Y3, Y2) & ((?[Y4 : obj] : (p_s(Y4, Y3) & $false)) & (![Y5 : obj, Y6 : obj] : ((p_s(Y5, Y3) & $false & p_s(Y6, Y3) & $false) => ((Y5 = Y6)))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_r(X7, Y8) => ~(p_r(Y8, X7))))).
tff(ax_3, axiom, (![X9 : obj, V10 : dat] : ~(dp_d(X9, V10) & $false))).
tff(ax_4, axiom, (![X11 : obj, V12 : dat] : (dp_d(X11, V12) => ((?[Y13 : obj] : (p_s(Y13, X11) & (?[V14 : dat, V15 : dat] : (dp_d(Y13, V14) & $true & dp_d(Y13, V15) & $true & (V14 != V15))))) & (![Y16 : obj, Y17 : obj] : ((p_s(Y16, X11) & (?[V18 : dat, V19 : dat] : (dp_d(Y16, V18) & $true & dp_d(Y16, V19) & $true & (V18 != V19))) & p_s(Y17, X11) & (?[V20 : dat, V21 : dat] : (dp_d(Y17, V20) & $true & dp_d(Y17, V21) & $true & (V20 != V21)))) => ((Y16 = Y17)))))))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj, Z42 : obj, W43 : dat] : ((named(X22) & named(Y23) & ((?[Y24 : obj] : (p_r(X22, Y24) & (![Y25 : obj, Y26 : obj] : ((p_r(Y24, Y25) & $true & p_r(Y24, Y26) & $true) => ((Y25 = Y26)))))) & (![Y27 : obj, Y28 : obj] : ((p_r(X22, Y27) & (![Y29 : obj, Y30 : obj] : ((p_r(Y27, Y29) & $true & p_r(Y27, Y30) & $true) => ((Y29 = Y30)))) & p_r(X22, Y28) & (![Y31 : obj, Y32 : obj] : ((p_r(Y28, Y31) & $true & p_r(Y28, Y32) & $true) => ((Y31 = Y32))))) => ((Y27 = Y28))))) & ((?[Y33 : obj] : (p_r(Y23, Y33) & (![Y34 : obj, Y35 : obj] : ((p_r(Y33, Y34) & $true & p_r(Y33, Y35) & $true) => ((Y34 = Y35)))))) & (![Y36 : obj, Y37 : obj] : ((p_r(Y23, Y36) & (![Y38 : obj, Y39 : obj] : ((p_r(Y36, Y38) & $true & p_r(Y36, Y39) & $true) => ((Y38 = Y39)))) & p_r(Y23, Y37) & (![Y40 : obj, Y41 : obj] : ((p_r(Y37, Y40) & $true & p_r(Y37, Y41) & $true) => ((Y40 = Y41))))) => ((Y36 = Y37))))) & named(Z42) & p_r(X22, Z42) & p_r(Y23, Z42) & dp_d(X22, W43) & dp_d(Y23, W43)) => (X22 = Y23)))).
tff(ax_6, axiom, ((?[V44 : dat] : (dp_d(i_a, V44) & (~((dt_integer(V44) & dt_int_ge1(V44)))))) & (![V45 : dat, V46 : dat] : ((dp_d(i_a, V45) & (~((dt_integer(V45) & dt_int_ge1(V45)))) & dp_d(i_a, V46) & (~((dt_integer(V46) & dt_int_ge1(V46))))) => ((V45 = V46)))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
