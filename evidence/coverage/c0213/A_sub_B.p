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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (((?[V2 : dat, V3 : dat] : (dp_d(X1, V2) & (dt_integer(V2) & dt_int_le0(V2)) & dp_d(X1, V3) & (dt_integer(V3) & dt_int_le0(V3)) & (V2 != V3))) & (![V4 : dat, V5 : dat, V6 : dat] : ((dp_d(X1, V4) & (dt_integer(V4) & dt_int_le0(V4)) & dp_d(X1, V5) & (dt_integer(V5) & dt_int_le0(V5)) & dp_d(X1, V6) & (dt_integer(V6) & dt_int_le0(V6))) => ((V4 = V5) | (V4 = V6) | (V5 = V6))))) | dp_d(X1, lit_int_0))))).
tff(ax_2, axiom, (![X7 : obj] : ~(((?[V8 : dat, V9 : dat] : (dp_d(X7, V8) & (dt_integer(V8) & dt_int_le0(V8)) & dp_d(X7, V9) & (dt_integer(V9) & dt_int_le0(V9)) & (V8 != V9))) & (![V10 : dat, V11 : dat, V12 : dat] : ((dp_d(X7, V10) & (dt_integer(V10) & dt_int_le0(V10)) & dp_d(X7, V11) & (dt_integer(V11) & dt_int_le0(V11)) & dp_d(X7, V12) & (dt_integer(V12) & dt_int_le0(V12))) => ((V10 = V11) | (V10 = V12) | (V11 = V12))))) & dp_d(X7, lit_int_0)))).
tff(ax_3, axiom, (![X13 : obj, Y14 : obj] : ($true => (((Y14 = i_a)) | $true)))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj, Z17 : obj] : (($false & $false) => $false))).
tff(ax_5, axiom, (![X18 : obj, V19 : dat] : ($false => dp_d(X18, V19)))).
tff(ax_6, axiom, (![X20 : obj, V21 : dat] : (dp_d(X20, V21) => (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(X20, Y22) & ((?[Y25 : obj] : (p_r(Y22, Y25) & $false)) & (![Y26 : obj, Y27 : obj] : ((p_r(Y22, Y26) & $false & p_r(Y22, Y27) & $false) => ((Y26 = Y27))))) & p_r(X20, Y23) & ((?[Y28 : obj] : (p_r(Y23, Y28) & $false)) & (![Y29 : obj, Y30 : obj] : ((p_r(Y23, Y29) & $false & p_r(Y23, Y30) & $false) => ((Y29 = Y30))))) & p_r(X20, Y24) & ((?[Y31 : obj] : (p_r(Y24, Y31) & $false)) & (![Y32 : obj, Y33 : obj] : ((p_r(Y24, Y32) & $false & p_r(Y24, Y33) & $false) => ((Y32 = Y33)))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))))).
tff(ax_7, axiom, (![X34 : obj, Y35 : obj, W48 : dat] : ((named(X34) & named(Y35) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(X34, Y36) & (![Y39 : obj] : (p_r(Y36, Y39) => p_s(i_a, Y39))) & p_r(X34, Y37) & (![Y40 : obj] : (p_r(Y37, Y40) => p_s(i_a, Y40))) & p_r(X34, Y38) & (![Y41 : obj] : (p_r(Y38, Y41) => p_s(i_a, Y41)))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_r(Y35, Y42) & (![Y45 : obj] : (p_r(Y42, Y45) => p_s(i_a, Y45))) & p_r(Y35, Y43) & (![Y46 : obj] : (p_r(Y43, Y46) => p_s(i_a, Y46))) & p_r(Y35, Y44) & (![Y47 : obj] : (p_r(Y44, Y47) => p_s(i_a, Y47)))) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44)))) & dp_d(X34, W48) & dp_d(Y35, W48)) => (X34 = Y35)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
